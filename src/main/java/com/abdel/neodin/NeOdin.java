package com.abdel.neodin;

import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.object.builder.v1.entity.FabricDefaultAttributeRegistry;
import net.minecraft.core.Registry;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.core.registries.Registries;
import net.minecraft.resources.Identifier;
import net.minecraft.resources.ResourceKey;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.entity.MobCategory;

public class NeOdin implements ModInitializer {
    public static final String MOD_ID = "neodin";

    public static final ResourceKey<EntityType<?>> WATCHER_KEY =
            ResourceKey.create(Registries.ENTITY_TYPE, id("watcher"));

    public static final EntityType<WatcherEntity> WATCHER = Registry.register(
            BuiltInRegistries.ENTITY_TYPE,
            WATCHER_KEY,
            EntityType.Builder.of(WatcherEntity::new, MobCategory.MONSTER)
                    .sized(0.6f, 2.9f)
                    .eyeHeight(2.65f)
                    .clientTrackingRange(10)
                    .build(WATCHER_KEY));

    public static Identifier id(String path) {
        return Identifier.fromNamespaceAndPath(MOD_ID, path);
    }

    @Override
    public void onInitialize() {
        FabricDefaultAttributeRegistry.register(WATCHER, WatcherEntity.createAttributes());
    }
}
