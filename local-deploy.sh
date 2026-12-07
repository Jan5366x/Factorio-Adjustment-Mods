#!/usr/bin/env bash
# Packs each mod folder into build/<folder>_<version>.zip (with the folder
# itself inside the zip). For each mod it asks whether to copy the zip into
# the local Factorio mods directory, replacing an existing zip of the same
# name and version. Without a terminal to ask, the zips stay in build/ only.
#
# Usage: ./local-deploy.sh            # deploy all mods listed in MODS
#        ./local-deploy.sh <mod> ...  # deploy only the given mod folders
set -euo pipefail

# Mod folders in this repository to deploy. Add new mods here.
MODS=(
  "razi-protocol-early-foundation"
)

FACTORIO_MODS_DIR="${FACTORIO_MODS_DIR:-$HOME/.factorio/mods}"

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="$REPO_DIR/build"

if (( $# > 0 )); then
  MODS=("$@")
fi

mkdir -p "$BUILD_DIR"

for mod in "${MODS[@]}"; do
  mod="${mod%/}"
  if [[ ! -f "$REPO_DIR/$mod/info.json" ]]; then
    echo "Skipping '$mod': no info.json found in $REPO_DIR/$mod" >&2
    continue
  fi

  version="$(sed -n 's/^[[:space:]]*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' \
    "$REPO_DIR/$mod/info.json" | head -n 1)"
  if [[ -z "$version" ]]; then
    echo "Skipping '$mod': no version found in $REPO_DIR/$mod/info.json" >&2
    continue
  fi

  zip_name="${mod}_${version}.zip"
  zip_file="$BUILD_DIR/$zip_name"
  rm -f "$zip_file"

  # Zip from the repo root so the mod folder is the top-level entry.
  # Hidden files (e.g. .DS_Store, editor folders) are left out.
  (cd "$REPO_DIR" && zip -qr "$zip_file" "$mod" -x "$mod/.*" "$mod/*/.*")

  echo "Built $mod $version -> $zip_file"

  if [[ ! -t 0 ]]; then
    echo "  Not copied to the game (no terminal to ask)."
    continue
  fi
  read -r -p "  Copy to $FACTORIO_MODS_DIR? [Y/n] " answer
  if [[ -n "$answer" && ! "$answer" =~ ^[Yy]([Ee][Ss])?$ ]]; then
    echo "  Not copied, the zip stays in $BUILD_DIR."
    continue
  fi
  if [[ ! -d "$FACTORIO_MODS_DIR" ]]; then
    echo "  Factorio mods directory not found: $FACTORIO_MODS_DIR, the zip stays in $BUILD_DIR." >&2
    continue
  fi

  cp -f "$zip_file" "$FACTORIO_MODS_DIR/$zip_name"
  echo "  Deployed -> $FACTORIO_MODS_DIR/$zip_name"

  # Collect other copies of the mod: unzipped folder, unversioned zip and
  # other versions (zipped or unzipped). The version pattern keeps mods whose
  # name only starts with this one (e.g. "<mod>_extra") out of the list.
  others=()
  for other in "$FACTORIO_MODS_DIR/$mod" "$FACTORIO_MODS_DIR/$mod.zip" "$FACTORIO_MODS_DIR/${mod}_"*; do
    [[ -e "$other" || -L "$other" ]] || continue
    [[ "$other" == "$FACTORIO_MODS_DIR/$zip_name" ]] && continue
    name="$(basename "$other")"
    if [[ "$name" == "$mod" || "$name" == "$mod.zip" ]] \
      || [[ "$name" =~ ^"$mod"_[0-9]+\.[0-9]+\.[0-9]+(\.zip)?$ ]]; then
      others+=("$other")
    fi
  done

  if (( ${#others[@]} > 0 )); then
    echo "  Other copies of $mod found:"
    printf '    %s\n' "${others[@]}"
    if [[ -t 0 ]]; then
      read -r -p "  Remove them? [y/N] " answer
      if [[ "$answer" =~ ^[Yy]([Ee][Ss])?$ ]]; then
        rm -rf -- "${others[@]}"
        echo "  Removed ${#others[@]} other copies of $mod."
      else
        echo "  Kept them."
      fi
    else
      echo "  Not removed (no terminal to ask). Run the script interactively to remove them." >&2
    fi
  fi
done
