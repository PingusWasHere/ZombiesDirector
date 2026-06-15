from __future__ import annotations

import json
import re
import sys
from pathlib import Path


def format_parameters(value: str) -> list[str]:
    return sorted(re.findall(r"\{[a-zA-Z0-9_]+\}", value))


def main() -> int:
    root = Path(sys.argv[1]).resolve()
    directory = root / "source" / "ui" / "localization"
    catalogs: dict[str, dict[str, str]] = {}
    errors: list[str] = []

    for path in sorted(directory.glob("*.json")):
        data = json.loads(path.read_text(encoding="utf-8"))
        catalogs[path.stem] = data
        for key, value in data.items():
            if not key or not isinstance(value, str) or not value.strip():
                errors.append(f"{path}: empty entry {key}")

    if "english" not in catalogs:
        errors.append("The english catalog is required")

    if errors:
        print("\n".join(errors))
        return 1
    print(f"Localization valid: {len(catalogs['english'])} keys")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
