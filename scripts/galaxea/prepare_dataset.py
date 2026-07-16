"""Cache the branch-only Galaxea LeRobot v2.1 dataset before openpi loads it."""

from huggingface_hub import snapshot_download
from lerobot.common.datasets.lerobot_dataset import HF_LEROBOT_HOME

REPO_ID = "pengyue-polaron/nyush-galaxea-a1-fruit-placement-eef-v21"


def main() -> None:
    snapshot_download(
        REPO_ID,
        repo_type="dataset",
        revision="main",
        local_dir=HF_LEROBOT_HOME / REPO_ID,
        max_workers=4,
    )


if __name__ == "__main__":
    main()
