#!/usr/bin/env bash
set -euo pipefail

generated=$1
current_version=$(jq -er '.gowaSource.openapiVersion // .version' package.json)
next_version=$(jq -er .version "$generated/package.json")
current_source=$(jq -r '.gowaSource.commit // ""' package.json)
next_source=$(jq -er .gowaSource.commit "$generated/package.json")

if [[ "$current_version" != "$next_version" &&
      "$(printf '%s\n' "$current_version" "$next_version" | sort -V | tail -n1)" == "$current_version" ]]; then
  echo "Skipping OpenAPI $next_version because main already tracks $current_version."
  exit 0
fi
if [[ "$current_version" == "$next_version" && -n "$current_source" && "$current_source" != "$next_source" ]]; then
  echo "OpenAPI $next_version already tracks a different GOWA commit." >&2
  exit 1
fi

for file in api.ts base.ts common.ts configuration.ts index.ts package.json tsconfig.esm.json tsconfig.json; do
  cp "$generated/$file" "$file"
done
rsync -a --delete "$generated/docs/" docs/
