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

cp "$root/scripts/smoke-package.cts" .
./node_modules/.bin/tsc --ignoreConfig --strict --module NodeNext --lib ES2022,DOM smoke-package.cts
node smoke-package.cjs
node --input-type=module -e '
  import {AppApi, Configuration} from "@aldinokemal2104/gowa-sdk-node";
  if (!(new AppApi(new Configuration()) instanceof AppApi)) process.exit(1);
'
