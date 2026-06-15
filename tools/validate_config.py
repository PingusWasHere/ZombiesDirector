from __future__ import annotations

import re
import sys
from pathlib import Path


REQUIRED = {
    "zd_enabled",
    "zd_debug",
    "zd_seed",
    "zd_difficulty",
    "zd_director_enabled",
    "zd_contracts_enabled",
    "zd_mutations_enabled",
    "zd_upgrades_enabled",
    "zd_vote_duration",
    "zd_language",
    "zd_safe_mode",
}


def main() -> int:
    root = Path(sys.argv[1]).resolve()
    config_dir = root / "config"
    seen: set[str] = set()
    errors: list[str] = []

    for path in sorted(config_dir.glob("*.cfg")):
        for line_number, raw_line in enumerate(
            path.read_text(encoding="utf-8").splitlines(), start=1
        ):
            line = raw_line.strip()
            if not line or line.startswith("//") or line.startswith("#"):
                continue
            match = re.fullmatch(r'set\s+([a-z0-9_]+)\s+"?([^"]*)"?', line)
            if not match:
                errors.append(f"{path}:{line_number}: invalid configuration line")
                continue
            key = match.group(1)
            if key in seen:
                errors.append(f"{path}:{line_number}: cle dupliquee {key}")
            seen.add(key)

    missing = sorted(REQUIRED - seen)
    if missing:
        errors.append("Missing required keys: " + ", ".join(missing))

    if errors:
        print("\n".join(errors))
        return 1
    print(f"Configuration valid: {len(seen)} keys")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
