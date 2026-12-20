package com.abdel.neodin.client;

import com.abdel.neodin.NeOdin;
import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.rendering.v1.EntityModelLayerRegistry;
import net.fabricmc.fabric.api.client.rendering.v1.EntityRendererRegistry;

public class NeOdinClient implements ClientModInitializer {
    @Override
    public void onInitializeClient() {
        EntityModelLayerRegistry.registerModelLayer(WatcherModel.LAYER, WatcherModel::createBodyLayer);
        EntityRendererRegistry.register(NeOdin.WATCHER, WatcherRenderer::new);
    }
}
