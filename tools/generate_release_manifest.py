from __future__ import annotations

import hashlib
import json
import sys
from pathlib import Path


def main() -> int:
    release_root = Path(sys.argv[1]).resolve()
    files = []
    for path in sorted(release_root.rglob("*")):
        if path.is_file() and path.name != "release_manifest.json":
            digest = hashlib.sha256(path.read_bytes()).hexdigest()
            files.append(
                {
                    "path": path.relative_to(release_root).as_posix(),
                    "sha256": digest,
                    "size": path.stat().st_size,
                }
            )

    manifest = {
        "project": "zdirector",
        "version": "1.0.0",
        "creator": "PingusWasHere",
        "files": files,
    }
    output = release_root / "release_manifest.json"
    output.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    print(f"Manifest generated: {len(files)} files")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
