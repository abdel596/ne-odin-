package com.abdel.neodin;

import net.minecraft.ChatFormatting;
import net.minecraft.core.particles.ParticleTypes;
import net.minecraft.network.chat.Component;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.damagesource.DamageSource;
import net.minecraft.world.effect.MobEffectInstance;
import net.minecraft.world.effect.MobEffects;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.ai.attributes.AttributeSupplier;
import net.minecraft.world.entity.ai.attributes.Attributes;
import net.minecraft.world.entity.ai.goal.FloatGoal;
import net.minecraft.world.entity.ai.goal.LookAtPlayerGoal;
import net.minecraft.world.entity.ai.goal.MeleeAttackGoal;
import net.minecraft.world.entity.monster.Monster;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.level.Level;
import net.minecraft.world.phys.Vec3;

/**
 * Наблюдатель.
 * Фаза СЛЕЖКИ: стоит вдалеке и смотрит. Заметишь — посмотрит в ответ и исчезнет.
 * Фаза ОХОТЫ (в темноте, если долго не смотреть на него, или если ударить его):
 * бежит к игроку, но замирает, пока ты на него смотришь. Подпустишь вплотную — скример.
 */
public class WatcherEntity extends Monster {
    private int life;
    private int seenTicks;
    private int unseenTicks;
    private int huntTicks;
    private boolean hunting;

    public WatcherEntity(EntityType<? extends Monster> type, Level level) {
        super(type, level);
        this.xpReward = 25;
    }

    public static AttributeSupplier.Builder createAttributes() {
        return Monster.createMonsterAttributes()
                .add(Attributes.MAX_HEALTH, 80.0)
                .add(Attributes.MOVEMENT_SPEED, 0.34)
                .add(Attributes.ATTACK_DAMAGE, 10.0)
                .add(Attributes.FOLLOW_RANGE, 96.0)
                .add(Attributes.KNOCKBACK_RESISTANCE, 1.0)
                .add(Attributes.STEP_HEIGHT, 1.5);
    }

    @Override
    protected void registerGoals() {
        this.goalSelector.addGoal(0, new FloatGoal(this));
        this.goalSelector.addGoal(2, new MeleeAttackGoal(this, 1.35, true));
        this.goalSelector.addGoal(8, new LookAtPlayerGoal(this, Player.class, 96.0f));
    }

    @Override
    public void tick() {
        super.tick();
        if (!(this.level() instanceof ServerLevel level) || this.isNoAi()) {
            return;
        }
        life++;

        Player player = level.getNearestPlayer(this, 96.0);
        if (player == null || player.isSpectator()) {
            if (life > 200) vanish(level, false);
            return;
        }

        double dist = this.distanceTo(player);
        boolean looking = isLookedAtBy(player);
        this.getLookControl().setLookAt(player, 60.0f, 60.0f);

        if (!hunting) {
            this.getNavigation().stop();
            this.setTarget(null);

            if (dist < 8.0) {
                vanish(level, true);
                return;
            }
            if (looking) {
                seenTicks++;
                if (seenTicks == 1) onSeen(level, player);
                if (seenTicks > 30) {
                    vanish(level, true);
                    return;
                }
            } else {
                seenTicks = 0;
                unseenTicks++;
            }

            boolean dark = level.getMaxLocalRawBrightness(player.blockPosition()) < 8;
            if (unseenTicks > 400 && dark && !player.isCreative() && this.random.nextInt(200) == 0) {
                startHunt(level, player);
            }
            if (life > 20 * 120) {
                vanish(level, false);
            }
        } else {
            huntTicks++;
            if (looking && dist < 16.0) {
                // Замирает, пока на него смотрят
                this.getNavigation().stop();
                this.setTarget(null);
                this.setDeltaMovement(0.0, this.getDeltaMovement().y, 0.0);
                if (dist < 3.5) {
                    jumpscare(level, player);
                    return;
                }
            } else {
                this.setTarget(player);
            }
            if (huntTicks > 20 * 45 || player.isCreative()) {
                vanish(level, true);
            }
        }
    }

    private boolean isLookedAtBy(Player player) {
        Vec3 view = player.getViewVector(1.0f).normalize();
        Vec3 toMe = new Vec3(
                this.getX() - player.getX(),
                this.getY() + this.getBbHeight() * 0.6 - player.getEyeY(),
                this.getZ() - player.getZ()).normalize();
        return view.dot(toMe) > 0.97 && player.hasLineOfSight(this);
    }

    private void onSeen(ServerLevel level, Player player) {
        player.addEffect(new MobEffectInstance(MobEffects.DARKNESS, 60, 0, false, false));
        level.playSound(null, player.blockPosition(), SoundEvents.WARDEN_HEARTBEAT, SoundSource.HOSTILE, 1.0f, 0.8f);
    }

    private void startHunt(ServerLevel level, Player player) {
        hunting = true;
        huntTicks = 0;
        level.playSound(null, player.blockPosition(), SoundEvents.ENDERMAN_STARE, SoundSource.HOSTILE, 1.0f, 0.5f);
        player.displayClientMessage(Component.literal("Беги.").withStyle(ChatFormatting.DARK_RED), true);
    }

    private void jumpscare(ServerLevel level, Player player) {
        player.addEffect(new MobEffectInstance(MobEffects.DARKNESS, 80, 0, false, false));
        level.playSound(null, player.blockPosition(), SoundEvents.ENDERMAN_SCREAM, SoundSource.HOSTILE, 1.5f, 0.5f);
        player.hurtServer(level, this.damageSources().mobAttack(this), 8.0f);
        vanish(level, true);
    }

    private void vanish(ServerLevel level, boolean loud) {
        level.sendParticles(ParticleTypes.LARGE_SMOKE, this.getX(), this.getY() + 1.5, this.getZ(),
                40, 0.3, 0.8, 0.3, 0.01);
        if (loud) {
            level.playSound(null, this.getX(), this.getY(), this.getZ(),
                    SoundEvents.ENDERMAN_TELEPORT, SoundSource.HOSTILE, 0.8f, 0.5f);
        }
        this.discard();
    }

    @Override
    public boolean hurtServer(ServerLevel level, DamageSource source, float amount) {
        boolean hurt = super.hurtServer(level, source, amount);
        if (hurt && !hunting && source.getEntity() instanceof Player player) {
            startHunt(level, player);
        }
        return hurt;
    }

    @Override
    protected SoundEvent getAmbientSound() {
        return null;
    }

    @Override
    protected SoundEvent getHurtSound(DamageSource source) {
        return SoundEvents.ENDERMAN_HURT;
    }

    @Override
    protected SoundEvent getDeathSound() {
        return SoundEvents.ENDERMAN_DEATH;
    }
}
