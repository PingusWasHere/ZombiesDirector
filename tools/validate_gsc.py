from __future__ import annotations

import re
import sys
from pathlib import Path


FORBIDDEN = tuple(
    "".join(parts)
    for parts in (
        ("TO", "DO"),
        ("FIX", "ME"),
        ("ST", "UB"),
        ("MO", "CK"),
        ("NOT_", "IMPLEMENTED"),
        ("your_", "path_here"),
        ("C:", "\\", "Users", "\\"),
    )
)


def validate_file(path: Path) -> list[str]:
    text = path.read_text(encoding="utf-8")
    errors: list[str] = []

    if text.count("{") != text.count("}"):
        errors.append(f"{path}: accolades non equilibrees")

    functions = re.findall(r"(?m)^([a-zA-Z_][a-zA-Z0-9_]*)\s*\([^;]*\)\s*\{", text)
    duplicates = sorted({name for name in functions if functions.count(name) > 1})
    for name in duplicates:
        errors.append(f"{path}: fonction dupliquee {name}")

    for token in FORBIDDEN:
        if token.lower() in text.lower():
            errors.append(f"{path}: marqueur interdit {token}")

    for match in re.finditer(r"for\s*\(\s*;\s*;\s*\)\s*\{(.*?)\}", text, re.S):
        if "wait " not in match.group(1) and "waittill" not in match.group(1):
            errors.append(f"{path}: boucle permanente sans attente detectee")

    return errors


def main() -> int:
    root = Path(sys.argv[1]).resolve()
    errors: list[str] = []
    files = sorted((root / "source" / "scripts").rglob("*.gsc"))
    if not files:
        errors.append("No GSC files found")

    for path in files:
        errors.extend(validate_file(path))

    if errors:
        print("\n".join(errors))
        return 1
    print(f"GSC valid: {len(files)} files")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
