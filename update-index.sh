#!/usr/bin/env bash
# Rebuild index.json (the Blender remote repository listing) from extensions.txt.
# Each zip is downloaded from its GitHub release, indexed by Blender's own
# `extension server-generate`, and its archive_url is pointed back at that release
# asset, so Blender downloads it from GitHub Releases (and the download is counted).
#   bash update-index.sh
set -euo pipefail
cd "$(dirname "$0")"
blender() { flatpak run --command=blender org.blender.Blender -b --factory-startup "$@"; }

# Work folder inside this one: the Flatpak Blender can't see /tmp.
work="$PWD/.work"
rm -rf "$work"; mkdir -p "$work/repo"
trap 'rm -rf "$work"' EXIT
urls="$work/urls.tsv"
: > "$urls"

while read -r repo tag asset; do
  [[ -z ${repo:-} || $repo == \#* ]] && continue
  gh release download "$tag" -R "$repo" -p "$asset" -D "$work/repo" --clobber
  printf '%s\t%s\n' "$asset" "https://github.com/$repo/releases/download/$tag/$asset" >> "$urls"
done < extensions.txt

blender --command extension server-generate --repo-dir "$work/repo"

python3 - "$work/repo/index.json" "$urls" index.json <<'PY'
import json, os, sys
src, urls_file, out = sys.argv[1:]
urls = dict(line.rstrip("\n").split("\t") for line in open(urls_file) if line.strip())
index = json.load(open(src))
for ext in index["data"]:
    name = os.path.basename(ext["archive_url"])
    if name not in urls:
        sys.exit(f"update-index.sh: no release URL for {name}")
    ext["archive_url"] = urls[name]
with open(out, "w") as f:
    json.dump(index, f, indent=2)
    f.write("\n")
print("index.json:", ", ".join(f'{e["id"]} {e["version"]}' for e in index["data"]))
PY
