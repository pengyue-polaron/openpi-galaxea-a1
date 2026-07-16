"""Run an openpi script with PyAV selected for the pinned LeRobot dependency."""

import runpy
import sys

import lerobot.common.datasets.lerobot_dataset as lerobot_dataset


def main() -> None:
    if len(sys.argv) < 2:
        raise SystemExit(f"Usage: {sys.argv[0]} SCRIPT [ARGS ...]")

    script = sys.argv[1]
    sys.argv = sys.argv[1:]
    lerobot_dataset.get_safe_default_codec = lambda: "pyav"
    runpy.run_path(script, run_name="__main__")


if __name__ == "__main__":
    main()
