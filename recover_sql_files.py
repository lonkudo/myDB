#!/usr/bin/env python3

from pathlib import Path
from sql_split_manifest import manifest

ROOT = Path(".").resolve()
RECOVER_DIR = ROOT / "recovered"
RECOVER_DIR.mkdir(exist_ok=True)


for item in manifest:

    rel = Path(item["relative_dir"])

    # safety: remove accidental recovered prefix
    if rel.parts and rel.parts[0] == "recovered":
        rel = Path(*rel.parts[1:])

    output_dir = RECOVER_DIR / rel
    output_dir.mkdir(parents=True, exist_ok=True)

    output_file = output_dir / item["original_name"]

    print(f"\nRecovering: {output_file}")

    with open(output_file, "wb") as out:
        for part in item["parts"]:
            part_path = ROOT / rel / part if (rel != Path(".")) else ROOT / part

            if not part_path.exists():
                print(f"Missing part: {part_path}")
                continue

            with open(part_path, "rb") as pf:
                while True:
                    chunk = pf.read(1024 * 1024)
                    if not chunk:
                        break
                    out.write(chunk)

    print(f"Recovered: {output_file}")

print("\nAll files recovered successfully.")