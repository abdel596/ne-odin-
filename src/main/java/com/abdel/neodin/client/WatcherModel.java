package com.abdel.neodin.client;

import com.abdel.neodin.NeOdin;
import net.minecraft.client.model.HumanoidModel;
import net.minecraft.client.model.geom.ModelLayerLocation;
import net.minecraft.client.model.geom.ModelPart;
import net.minecraft.client.model.geom.PartPose;
import net.minecraft.client.model.geom.builders.CubeDeformation;
import net.minecraft.client.model.geom.builders.CubeListBuilder;
import net.minecraft.client.model.geom.builders.LayerDefinition;
import net.minecraft.client.model.geom.builders.MeshDefinition;
import net.minecraft.client.model.geom.builders.PartDefinition;
import net.minecraft.client.renderer.entity.state.HumanoidRenderState;

/** Высокая худая фигура (~2.9 блока): вытянутая голова, руки ниже колен. */
public class WatcherModel extends HumanoidModel<HumanoidRenderState> {
    public static final ModelLayerLocation LAYER = new ModelLayerLocation(NeOdin.id("watcher"), "main");

    public WatcherModel(ModelPart root) {
        super(root);
    }

    public static LayerDefinition createBodyLayer() {
        MeshDefinition mesh = HumanoidModel.createMesh(CubeDeformation.NONE, 0.0f);
        PartDefinition root = mesh.getRoot();

        PartDefinition head = root.addOrReplaceChild("head",
                CubeListBuilder.create().texOffs(0, 0).addBox(-4.0f, -10.0f, -4.0f, 8.0f, 10.0f, 8.0f),
                PartPose.offset(0.0f, -28.0f, 0.0f));
        // "hat" нужен HumanoidModel (в разных версиях он дочерний у head или у root)
        head.addOrReplaceChild("hat", CubeListBuilder.create(), PartPose.ZERO);
        root.addOrReplaceChild("hat", CubeListBuilder.create(), PartPose.offset(0.0f, -28.0f, 0.0f));

        root.addOrReplaceChild("body",
                CubeListBuilder.create().texOffs(0, 20).addBox(-4.0f, 0.0f, -2.0f, 8.0f, 18.0f, 4.0f),
                PartPose.offset(0.0f, -28.0f, 0.0f));

        root.addOrReplaceChild("right_arm",
                CubeListBuilder.create().texOffs(24, 20).addBox(-2.0f, -2.0f, -1.5f, 3.0f, 36.0f, 3.0f),
                PartPose.offset(-5.0f, -26.0f, 0.0f));
        root.addOrReplaceChild("left_arm",
                CubeListBuilder.create().texOffs(24, 20).mirror().addBox(-1.0f, -2.0f, -1.5f, 3.0f, 36.0f, 3.0f),
                PartPose.offset(5.0f, -26.0f, 0.0f));

        root.addOrReplaceChild("right_leg",
                CubeListBuilder.create().texOffs(36, 20).addBox(-1.5f, 0.0f, -1.5f, 3.0f, 34.0f, 3.0f),
                PartPose.offset(-2.0f, -10.0f, 0.0f));
        root.addOrReplaceChild("left_leg",
                CubeListBuilder.create().texOffs(36, 20).mirror().addBox(-1.5f, 0.0f, -1.5f, 3.0f, 34.0f, 3.0f),
                PartPose.offset(2.0f, -10.0f, 0.0f));

        return LayerDefinition.create(mesh, 64, 64);
    }
}
