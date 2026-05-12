#!/usr/bin/env python3

import math
from pathlib import Path

MAX_SIZE_MB = 50
CHUNK_SIZE = MAX_SIZE_MB * 1024 * 1024

ROOT_DIR = Path(".").resolve()
RECOVER_DIR_NAME = "recovered"

split_manifest = []


def split_file(filepath: Path):
    filesize = filepath.stat().st_size
    total_parts = math.ceil(filesize / CHUNK_SIZE)

    print(f"\nSplitting: {filepath}")
    print(f"Size: {filesize / (1024*1024):.2f} MB")
    print(f"Parts: {total_parts}")

    parts = []

    with open(filepath, "rb") as src:
        for i in range(total_parts):
            part_path = filepath.with_name(
                f"{filepath.stem}_part{i+1:03d}{filepath.suffix}"
            )

            with open(part_path, "wb") as dst:
                remaining = CHUNK_SIZE

                while remaining > 0:
                    chunk = src.read(min(1024 * 1024, remaining))
                    if not chunk:
                        break
                    dst.write(chunk)
                    remaining -= len(chunk)

            parts.append(part_path.name)
            print(f"Created: {part_path.name}")

    # delete original AFTER success
    filepath.unlink()
    print(f"Removed original: {filepath}")

    return {
        "original_name": filepath.name,
        "parts": parts,
        "relative_dir": str(filepath.parent.relative_to(ROOT_DIR)),
    }


# =========================
# SCAN SAFELY
# =========================
for sql_file in ROOT_DIR.rglob("*.sql"):

    # skip recovered folder
    if RECOVER_DIR_NAME in sql_file.parts:
        continue

    # skip already split files
    if "_part" in sql_file.stem:
        continue

    if sql_file.stat().st_size > CHUNK_SIZE:
        split_manifest.append(split_file(sql_file))


# =========================
# SAVE MANIFEST
# =========================
manifest_file = ROOT_DIR / "sql_split_manifest.py"

with open(manifest_file, "w", encoding="utf-8") as f:
    f.write("manifest = ")
    f.write(repr(split_manifest))

print("\nDone splitting.")
print(f"Manifest saved: {manifest_file}")