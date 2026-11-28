# GOWA Node SDK

The official TypeScript and JavaScript client for the GOWA REST API.

```sh
npm install @aldinokemal2104/gowa-sdk-node
```

Each SDK version targets the GOWA server release with the same version.
For GOWA v9.11.0, install `@aldinokemal2104/gowa-sdk-node@9.11.0`.

```ts
import { AppApi, Configuration } from "@aldinokemal2104/gowa-sdk-node";

const app = new AppApi(new Configuration({ basePath: "http://localhost:3000" }));
const { data } = await app.appStatus("your-device-id");
```

Set `username` and `password` in `Configuration` if your GOWA server uses HTTP
Basic authentication. See the [REST API contract](https://github.com/aldinokemal/go-whatsapp-web-multidevice/blob/v9.11.0/docs/openapi.yaml)
for device-scoped routes and request fields.

The GitHub Packages SDK remains under `@aldinokemal/sdk-node-whatsapp-web-multidevice`.
The checked-in client in the repository root is the legacy 8.3.0 source.
The workflow generates new clients directly from the tagged GOWA API contract.
Use the new import above when upgrading. Review positional method arguments
against the generated TypeScript signatures when upgrading from the 8.x SDK.

## Releases

The GOWA release workflow dispatches this repository with a stable GOWA tag and
its commit SHA. This repository generates the client from that exact tag,
builds and tests the npm tarball in a clean consumer, publishes it, and verifies
an anonymous install of the exact version from the public registry.
An hourly GitHub Actions schedule also checks the latest stable GOWA release
and skips generation when that release is already published on npm.

For a manual validation, run **Release SDK** with a stable GOWA tag or leave
the tag blank for the latest release. Leave
**Publish to npm** unchecked. To publish or retry, run it on `main` with that
option checked.

The workflow uses [npm Trusted Publishing](https://docs.npmjs.com/trusted-publishers/)
for `@aldinokemal2104/gowa-sdk-node`, bound to GitHub owner `aldinokemal`,
repository `gowa-sdk-node`, and workflow `release.yml`. New versions publish
using GitHub Actions OIDC. To test authorization without publishing a new
version, run **Release SDK** on `main` for an already-published GOWA tag with
**Publish to npm** enabled. The workflow checks the OIDC exchange and installs
the existing version from npm in a fresh project.
