import numpy as np

from openpi.models import model as _model
from openpi.policies import galaxea_policy


def test_galaxea_inputs_and_outputs():
    data = {
        "observation/front_image": np.zeros((3, 480, 480), dtype=np.float32),
        "observation/wrist_image": np.zeros((3, 480, 640), dtype=np.float32),
        "observation/state": np.arange(14, dtype=np.float32),
        "actions": np.zeros((10, 8), dtype=np.float32),
        "prompt": b"put the banana into the blue plate",
    }

    inputs = galaxea_policy.GalaxeaInputs(model_type=_model.ModelType.PI05)(data)
    assert inputs["state"].shape == (14,)
    assert inputs["image"]["base_0_rgb"].shape == (480, 480, 3)
    assert inputs["image"]["left_wrist_0_rgb"].shape == (480, 640, 3)
    assert not inputs["image_mask"]["right_wrist_0_rgb"]
    assert inputs["actions"].shape == (10, 8)
    assert inputs["prompt"] == "put the banana into the blue plate"

    outputs = galaxea_policy.GalaxeaOutputs()({"actions": np.zeros((10, 32), dtype=np.float32)})
    assert outputs["actions"].shape == (10, 8)
