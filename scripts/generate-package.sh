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
let corrected = api.replace(
  /localVarFormParams\.append\('(weekdays|mentions)', \1\.join\(COLLECTION_FORMATS\.csv\)\);/g,
  (_, field) => `for (const item of ${field}) localVarFormParams.append('${field}', String(item));`,
);

// Some contracts add a new argument where existing callers pass Axios options.
// Widen all five signatures, then move legacy options once in the request builder.
const [major, minor] = openapiVersion.split(".").map(Number);
if (major >= 10) {
  for (const [since, method, slot, field, type] of [
    [7, "listChats", 7, "labelId", "string"],
    [7, "getChatMessages", 10, "includeLabels", "boolean"],
    [10, "listDevices", 3, "includeApiKeyScopes", "boolean"],
    [10, "sendVideo", 23, "asNote", "boolean"],
    [12, "sendImage", 22, "asGroupStatus", "boolean"],
    [12, "sendVideo", 24, "asGroupStatus", "boolean"],
  ]) {
    if (major === 10 && minor < since) continue;
    const signature = new RegExp(`^ +(?:public |async )?${method}(?:: async )?\\(.*$`, "gm");
    const parameter = `${field}?: ${type}`;
    let signatures = 0, builders = 0;
    corrected = corrected.replace(signature, line => {
      if (line.split("(")[1].split(", ")[slot - 1] !== parameter) {
        throw new Error(`Unexpected argument ${slot} for ${method}`);
      }
      signatures++;
      line = line.replace(parameter, `${parameter} | RawAxiosRequestConfig`);
      if (!line.endsWith("): Promise<RequestArgs> => {")) return line;
      builders++;
      return `${line}
            if (typeof ${field} === 'object' && ${field} !== null) {
                options = ${field};
                ${field} = undefined;
            }`;
    });
    if (signatures !== 5 || builders !== 1) throw new Error(`Unexpected generated API for ${method}`);
  }
}

// OpenAPI 10.9 inserted the idempotency key before the body when adding members.
// Accept the old (device, body, options) order too and shift it in the request builder.
if (major > 10 || (major === 10 && minor >= 9)) {
  const signature = /^( +(?:public |async )?addParticipantToGroup(?:: async )?\(xDeviceId\?: string, idempotencyKey\?: string)(, manageParticipantRequest\?: ManageParticipantRequest)(, options.*)$/gm;
  let signatures = 0, builders = 0;
  corrected = corrected.replace(signature, (_, key, body, rest) => {
    signatures++;
    const line = `${key} | ManageParticipantRequest${body} | RawAxiosRequestConfig${rest}`;
    if (!line.endsWith("): Promise<RequestArgs> => {")) return line;
    builders++;
    return `${line}
            if (typeof idempotencyKey === 'object' && idempotencyKey !== null) {
                options = manageParticipantRequest as RawAxiosRequestConfig ?? options;
                manageParticipantRequest = idempotencyKey;
                idempotencyKey = undefined;
            }`;
  });
  if (signatures !== 5 || builders !== 1) throw new Error("Unexpected generated API for addParticipantToGroup");
}

if (major > 10 || (major === 10 && minor >= 10)) {
  // Required parameters sort first. Keep the existing (deviceId, callId) order
  // and let a Device API key supply the slot when callers pass undefined.
  corrected = corrected
    .replace(/(openCallVideo|openVoiceCallAudio)(: async )?\(callId: string, deviceId\?: string,/g,
      "$1$2(deviceId: string | undefined, callId: string,")
    .replace(/(openCallVideo|openVoiceCallAudio)\(callId, deviceId, options\)/g, "$1(deviceId, callId, options)");
  const calls = join(directory, "docs/CallApi.md");
  writeFileSync(calls, readFileSync(calls, "utf8").replaceAll("    callId,\n    deviceId\n", "    deviceId,\n    callId\n"));

  // Axios replaces the Authorization header whenever its Basic auth option is set.
  corrected = corrected.replaceAll("await setBearerAuthToObject(localVarHeaderParameter, configuration)",
    "$&\n            if (localVarHeaderParameter.Authorization) delete localVarRequestOptions.auth");
  // Rotation preserves scopes only for a zero-byte body. The serializer turns undefined into {}.
  corrected = corrected.replaceAll("localVarRequestOptions.data = serializeDataIfNeeded(deviceApiKeyRequest,",
    "if (deviceApiKeyRequest !== undefined) $&");
}
writeFileSync(apiPath, corrected);
JS

cp "$root/README.md" "$output/README.md"
