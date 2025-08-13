

DATASET_NAME="360_v2"
SCENE_LIST="garden bicycle stump bonsai counter kitchen room treehill flowers"
IMAGES_DIR="images_4"

# DATASET_NAME="renders_colmap"
# SCENE_LIST="shiny_kitchen shiny_bedroom shiny_livingroom shiny_office multichromeball_kitchen_v2 multichromeball_identical_kitchen_v2 multichromeball_tint_kitchen_v2 multichromeball_value_kitchen_v2"
# IMAGES_DIR="images"

# DATASET_NAME="neural_catacaustics"
# SCENE_LIST="compost concave_bowl2 crazy_blade2 hallway_lamp multibounce silver_vase2 wateringcan2"
# IMAGES_DIR="images_4"

# DATASET_NAME="refnerf"
# SCENE_LIST="gardenspheres sedan toycar"
# IMAGES_DIR="images_4"

for SCENE in $SCENE_LIST;
do

    # mkdir -p data/$DATASET_NAME/$SCENE
    # cp -rv ../gaussian-splatting-raytraced/data/renders/$SCENE/sparse data/$DATASET_NAME/$SCENE
    # cp -rv ../gaussian-splatting-raytraced/data/renders_compressed_genprior/$SCENE/train/render data/$DATASET_NAME/$SCENE/images

    python train.py \
        train.gs_epochs=1 \
        train.no_densify=True \
        gs.dataset.source_path=data/$DATASET_NAME/$SCENE \
        gs.dataset.model_path=output/$DATASET_NAME/$SCENE \
        init_wC.matches_per_ref=10000 \
        init_wC.nns_per_ref=3 \
        init_wC.num_refs=100 \
        gs.dataset.images=$IMAGES_DIR

    # cp -rv output/$DATASET_NAME/$SCENE/point_cloud_edgs.ply ../gaussian-splatting-raytraced/data/renders/$SCENE/
    # cp -rv output/$DATASET_NAME/$SCENE/point_cloud_edgs.ply ../gaussian-splatting-raytraced/data/renders_compressed/$SCENE/
    # cp -rv output/$DATASET_NAME/$SCENE/point_cloud_edgs.ply ../gaussian-splatting-raytraced/data/real_datasets_v3_filmic/renders_priors/$SCENE/
    # cp -rv output/$DATASET_NAME/$SCENE/point_cloud_edgs.ply ../gaussian-splatting-raytraced/data/real_datasets_v3_filmic/neural_catacaustics_priors/$SCENE/

done
