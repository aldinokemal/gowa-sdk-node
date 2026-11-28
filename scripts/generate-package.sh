#!/usr/bin/env bash
set -euo pipefail

spec=$1
tag=$2
commit=$3
output=$4
root=$(cd "$(dirname "$0")/.." && pwd)
generator_version=7.27.0
generator_sha256=db9c4b738727698748746144394cb7ee96512fe50166555baaeeca9311ee1dba
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

[[ "$tag" =~ ^v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$ ]]
[[ "$commit" =~ ^[a-f0-9]{40}$ ]]
version=$(ruby "$root/scripts/openapi-version.rb" "$spec")
jar=${OPENAPI_GENERATOR_JAR:-"$scratch/openapi-generator.jar"}
if [[ -z "${OPENAPI_GENERATOR_JAR:-}" ]]; then
  curl --fail --silent --show-error --retry 3 --output "$jar" \
    "https://repo.maven.apache.org/maven2/org/openapitools/openapi-generator-cli/$generator_version/openapi-generator-cli-$generator_version.jar"
fi
printf '%s  %s\n' "$generator_sha256" "$jar" | shasum -a 256 -c -

java -jar "$jar" generate --generator-name typescript-axios --input-spec "$spec" \
  --output "$output" --git-user-id aldinokemal --git-repo-id gowa-sdk-node \
  --type-mappings set=Array \
  --additional-properties "npmName=@aldinokemal2104/gowa-sdk-node,npmVersion=$version,supportsES6=true,withInterfaces=true"

node --input-type=module - "$output" "$tag" "$commit" "$version" <<'JS'
import {readFileSync, writeFileSync} from "node:fs";
import {join} from "node:path";

const [directory, tag, commit, openapiVersion] = process.argv.slice(2);
const manifestPath = join(directory, "package.json");
const manifest = JSON.parse(readFileSync(manifestPath, "utf8"));
manifest.description = "Official TypeScript SDK for GOWA";
manifest.files = ["dist"];
manifest.publishConfig = {access: "public", registry: "https://registry.npmjs.org"};
manifest.gowaSource = {tag, commit, openapiVersion};
delete manifest.scripts.prepare;
manifest.devDependencies.typescript = "6.0.3";
writeFileSync(manifestPath, JSON.stringify(manifest, null, 2) + "\n");

const tsconfigPath = join(directory, "tsconfig.json");
const tsconfig = JSON.parse(readFileSync(tsconfigPath, "utf8"));
tsconfig.include = ["*.ts"];
writeFileSync(tsconfigPath, JSON.stringify(tsconfig, null, 2) + "\n");

const apiPath = join(directory, "api.ts");
const api = readFileSync(apiPath, "utf8");
// The server's multipart binder expects separate entries for array fields.
const corrected = api.replace(
  /localVarFormParams\.append\('(weekdays|mentions)', \1\.join\(COLLECTION_FORMATS\.csv\)\);/g,
  (_, field) => `for (const item of ${field}) localVarFormParams.append('${field}', String(item));`,
);
writeFileSync(apiPath, corrected);
JS

cp "$root/README.md" "$output/README.md"
