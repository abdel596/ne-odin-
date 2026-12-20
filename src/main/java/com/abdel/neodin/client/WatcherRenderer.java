package com.abdel.neodin.client;

import com.abdel.neodin.NeOdin;
import com.abdel.neodin.WatcherEntity;
import net.minecraft.client.renderer.entity.EntityRendererProvider;
import net.minecraft.client.renderer.entity.HumanoidMobRenderer;
import net.minecraft.client.renderer.entity.state.HumanoidRenderState;
import net.minecraft.core.BlockPos;
import net.minecraft.resources.Identifier;

public class WatcherRenderer extends HumanoidMobRenderer<WatcherEntity, HumanoidRenderState, WatcherModel> {
    private static final Identifier TEXTURE = NeOdin.id("textures/entity/watcher.png");

    public WatcherRenderer(EntityRendererProvider.Context context) {
        super(context, new WatcherModel(context.bakeLayer(WatcherModel.LAYER)), 0.5f);
    }

    @Override
    public HumanoidRenderState createRenderState() {
        return new HumanoidRenderState();
    }

    @Override
    public Identifier getTextureLocation(HumanoidRenderState state) {
        return TEXTURE;
    }

    /** Всегда «освещён»: в темноте видно чёрный силуэт и белые глаза. */
    @Override
    protected int getBlockLightLevel(WatcherEntity entity, BlockPos pos) {
        return 15;
    }
}
