from __future__ import annotations

import sys
from pathlib import Path


def main() -> int:
    root = Path(sys.argv[1]).resolve()
    manifest = root / "assets" / "ASSET_MANIFEST.md"
    if not manifest.is_file() or not manifest.read_text(encoding="utf-8").strip():
        print("The asset manifest is missing or empty")
        return 1
    print("Asset manifest valid")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
