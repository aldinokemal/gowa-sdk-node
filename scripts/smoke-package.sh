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

# Keep pre-Blast SDKs installable. A missing method on a 10.3+ client must
# fail type checking, so select the tests by contract version.
blast=$(node -p '
  const pkg = require("@aldinokemal2104/gowa-sdk-node/package.json");
  const [major, minor] = (pkg.gowaSource?.openapiVersion ?? pkg.version).split(".").map(Number);
  major > 10 || (major === 10 && minor >= 3)
')
cp "$root/scripts/smoke-package.cts" .
if [[ "$blast" == true ]]; then
  cp "$root/scripts/smoke-blast.cts" .
fi
./node_modules/.bin/tsc --ignoreConfig --strict --module NodeNext --lib ES2022,DOM ./*.cts
for smoke in ./*.cjs; do
  node "$smoke"
done
node --input-type=module -e '
  import {AppApi, Configuration} from "@aldinokemal2104/gowa-sdk-node";
  if (!(new AppApi(new Configuration()) instanceof AppApi)) process.exit(1);
'
