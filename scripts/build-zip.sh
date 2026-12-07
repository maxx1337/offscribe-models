#!/usr/bin/env bash
# Builds the model ZIP from the pinned Hugging Face revision in models/<id>.json.
# Every file is checked against size and SHA-256 before it goes into the ZIP.
#
#   scripts/build-zip.sh models/fastconformer-de-int8.json dist/
set -euo pipefail

MANIFEST="$1"
OUT="${2:-dist}"
command -v jq >/dev/null || { echo "jq fehlt"; exit 1; }
if command -v sha256sum >/dev/null; then SHA256=(sha256sum); else SHA256=(shasum -a 256); fi

ID=$(jq -r .id "$MANIFEST")
VERSION=$(jq -r .version "$MANIFEST")
REPO=$(jq -r .source.repo "$MANIFEST")
REV=$(jq -r .source.revision "$MANIFEST")
NAME="$ID-v$VERSION"

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$WORK/$NAME" "$OUT"

jq -c '.files[]' "$MANIFEST" | while read -r f; do
  file=$(jq -r .name <<<"$f"); sha=$(jq -r .sha256 <<<"$f"); size=$(jq -r .size <<<"$f")
  echo "fetch   $file"
  curl -fsSL --retry 4 -o "$WORK/$NAME/$file" "https://huggingface.co/$REPO/resolve/$REV/$file"
  actual_size=$(wc -c < "$WORK/$NAME/$file" | tr -d ' ')
  [[ "$actual_size" == "$size" ]] || { echo "Größe von $file: $actual_size statt $size"; exit 1; }
  echo "$sha  $WORK/$NAME/$file" | "${SHA256[@]}" -c --quiet
done

jq -r .attribution "$MANIFEST" > "$WORK/$NAME/LICENSE-MODEL.txt"
cp "$MANIFEST" "$WORK/$NAME/model.json"

# Reproducible archive: fixed timestamps, fixed order, no extra attributes, stored (ONNX barely compresses).
find "$WORK/$NAME" -type f -exec touch -d "2026-01-01T00:00:00Z" {} +
(cd "$WORK/$NAME" && TZ=UTC zip -X -0 -q "$WORK/$NAME.zip" $(ls | sort))
mv "$WORK/$NAME.zip" "$OUT/"
(cd "$OUT" && "${SHA256[@]}" "$NAME.zip" > "$NAME.zip.sha256")
echo "Fertig: $OUT/$NAME.zip"
cat "$OUT/$NAME.zip.sha256"
