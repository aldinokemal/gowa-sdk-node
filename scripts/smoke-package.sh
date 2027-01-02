#!/usr/bin/env bash
set -euo pipefail

package=$1
root=$(cd "$(dirname "$0")/.." && pwd)
consumer=$(mktemp -d)
trap 'rm -rf "$consumer"' EXIT
cd "$consumer"

unset NODE_AUTH_TOKEN NPM_TOKEN
export NPM_CONFIG_USERCONFIG="$consumer/user.npmrc"
export NPM_CONFIG_GLOBALCONFIG="$consumer/global.npmrc"
export NPM_CONFIG_REGISTRY=https://registry.npmjs.org
npm init --yes >/dev/null
npm install --no-audit --no-fund --no-package-lock "$package" typescript@6.0.3

# Select tests by contract version so older packages remain testable.
read -r major minor <<< "$(node -p '
  const pkg = require("@aldinokemal2104/gowa-sdk-node/package.json");
  (pkg.gowaSource?.openapiVersion ?? pkg.version).split(".").slice(0, 2).join(" ")
')"
cp "$root/scripts/smoke-package.cts" .
if (( major > 10 || (major == 10 && minor >= 3) )); then
  cp "$root/scripts/smoke-blast.cts" .
fi
if (( major > 10 || (major == 10 && minor >= 6) )); then
  cp "$root/scripts/smoke-account.cts" .
fi
if (( major > 10 || (major == 10 && minor >= 7) )); then
  cp "$root/scripts/smoke-chat.cts" .
fi
if (( major > 10 || (major == 10 && minor >= 9) )); then
  cp "$root/scripts/smoke-group.cts" .
fi
if (( major > 10 || (major == 10 && minor >= 10) )); then
  cp "$root/scripts/smoke-device.cts" .
fi
if (( major > 10 || (major == 10 && minor >= 12) )); then
  cp "$root/scripts/smoke-group-status.cts" .
fi
# The source OpenAPI decides which methods the generator must provide.
if [[ "${2:-}" == true ]]; then
  cp "$root/scripts/smoke-video.cts" .
fi
./node_modules/.bin/tsc --ignoreConfig --strict --module NodeNext --lib ES2022,DOM ./*.cts
for smoke in ./*.cjs; do
  node "$smoke"
done
node --input-type=module -e '
  import {AppApi, Configuration} from "@aldinokemal2104/gowa-sdk-node";
  if (!(new AppApi(new Configuration()) instanceof AppApi)) process.exit(1);
'
