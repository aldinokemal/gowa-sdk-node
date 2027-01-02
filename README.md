# GOWA Node SDK

The official TypeScript and JavaScript client for the GOWA REST API.

```sh
npm install @aldinokemal2104/gowa-sdk-node
```

New SDK releases use the OpenAPI document's `info.version` as the npm version.
The legacy npm package `9.11.0` contains OpenAPI `9.7.0` from GOWA `v9.11.0`.
During the transition, install a new OpenAPI version below npm's `latest` by
its exact version or with `npm install @aldinokemal2104/gowa-sdk-node@openapi`
once that dist-tag exists. An OpenAPI version that collides with an immutable
package from the old versioning policy must advance to an unused version.

```ts
import { DeviceApi, Configuration } from "@aldinokemal2104/gowa-sdk-node";

const devices = new DeviceApi(new Configuration({ basePath: "http://localhost:3000" }));
const { data } = await devices.getDeviceStatus("your-device-id");
```

Set `username` and `password` in `Configuration` if your GOWA server uses HTTP
Basic authentication. The package manifest records the matching GOWA tag in
`gowaSource.tag`. Use that tag's `docs/openapi.yaml` for device-scoped routes
and request fields.

The GitHub Packages SDK remains under `@aldinokemal/sdk-node-whatsapp-web-multidevice`.
Use the new import above when upgrading. Review positional method arguments
against the generated TypeScript signatures. In v10, send methods such as
`sendAudio` accept an optional idempotency key after the device ID. Pass
`undefined` in that position to omit the key when supplying later arguments.
From OpenAPI 10.9.0, `addParticipantToGroup` takes the same key before the body.
Calls in the old order still work.

## Group statuses in OpenAPI 10.12.0

Check `results.group_status` in `GET /app/info` before posting a group status.
Older servers ignore `as_group_status` and send an ordinary group message.
Use the group JID as `phone`. For text, set `as_group_status: true` in the
`sendMessage` body. For media, pass `true` as argument 22 of `sendImage` or
argument 24 of `sendVideo`. Leave `asNote` unset for a video status.
Axios options still work in their previous positions.

## Interactive replies and Chatwoot signatures in OpenAPI 10.11.0

Once published, install this version with `npm install @aldinokemal2104/gowa-sdk-node@10.11.0`.

Use a configured `SendApi` to answer a menu stored for the same device and chat.
Pass the body first, then the device ID and an optional idempotency key.
A Device API key needs both `whatsapp:read` and `whatsapp:send`.

```ts
await send.sendInteractiveReply({
  phone: "12025550101",
  reply_message_id: menuId,
  kind: "list",
  selected_id: "sales",
  title: "Sales",
}, "desk", idempotencyKey);
```

Use the row ID and title from the received list. For a native-flow quick reply,
set `kind: "native_flow"` and `name: "quick_reply"`. If you supply `params_json`,
pass a JSON string such as `JSON.stringify({ id: "sales" })`. The final JSON
object must fit in 8192 UTF-8 bytes.
This experimental method sends immediately. The bot may ignore the selection.

If Axios reports HTTP 503 with `error.response.data.code` set to
`RECIPIENT_LOOKUP_FAILED`, GOWA stopped before sending. Retry with backoff
and the same idempotency key.

With administrator Basic Auth, include `sign_msg: true` and `sign_delimiter: ": "`
in the config you pass to `ChatwootApi.chatwootUpsertDeviceConfig` to prefix
replies with the agent's name. Set `sign_msg` to `false` to disable signatures.
Omit either field to keep its device setting or pass `null` to inherit the
global value.

## Device API keys and video notes in OpenAPI 10.10.0

Install this version with `npm install @aldinokemal2104/gowa-sdk-node@10.10.0`.

Set `accessToken` to the raw Device API key in `Configuration`. When you also
set `username` and `password`, device routes use the key and admin routes use
Basic Auth. Call `devices.listDevices(20, 0, true)` to include active scopes.
`devices.rotateDeviceApiKey("sales")` keeps them. To replace them, pass the
full `{ scopes: [...] }` as argument 2. Save the new key from the response.

`openVoiceCallAudio(deviceId, callId)` and `openCallVideo(deviceId, callId)`
keep the same argument order. With a key, pass `undefined` for `deviceId`
to use its slot.

Use administrator Basic Auth for `GET /app/info`. Device keys cannot access
this route. Check `results.video_note` before passing `true` for
`asNote` after `allowReshare` in `sendVideo`. Axios options go last.
Existing calls with options in argument 23 of `sendVideo` or argument 3
of `listDevices` still work.

## Chat labels in OpenAPI 10.7.0

Check `results.labels` in `GET /app/info`. With a configured `ChatApi`, filter
by the label ID from `listLabels` and request label IDs on each returned chat.

```ts
const { data } = await chats.listChats("sales", 25, 0, undefined, false, undefined, "5", true);
```

Filtering by ID and including labels are independent. Set argument 8 of
`listChats` or argument 10 of `getChatMessages` to `true` to include label IDs.
Pass Axios options last (argument 9 or 11 respectively). Existing calls
that pass options in argument 7 of `listChats` or argument 10 of
`getChatMessages` still work when you omit the new arguments.

## Profile photos and channels in v10.6.0

Check `GET /app/info` for `results.newsletter_management` before creating a
channel or changing its notifications. Use the same device for each request.
If WhatsApp requires channel terms, accept them in the WhatsApp app first.

```ts
import { Configuration, NewsletterApi } from "@aldinokemal2104/gowa-sdk-node";

const channels = new NewsletterApi(new Configuration({ basePath: "http://localhost:3000" }));
const { data } = await channels.createNewsletter({ name: "Store updates" }, "sales");
const newsletter_id = data.results?.id;
if (newsletter_id) {
  await channels.muteNewsletter({ newsletter_id }, "sales");
}
```

Use `channels.unmuteNewsletter({ newsletter_id }, "sales")` to restore notifications.
If `results.remove_avatar` is true, call `users.userRemoveAvatar("sales")` on
a configured `UserApi` instance to delete that account's profile photo.

## Account and messaging methods in OpenAPI 10.5.0

Use a client generated from OpenAPI 10.5.0 or later. The 10.4.0
package predates these methods. With a configured `MessageApi` instance, pass
the original poll ID, the body and the device ID in that order.

```ts
const { data: vote } = await messages.voteInPoll(
  pollID, { phone: "120363025246125486@g.us", options: ["Sushi"] }, "sales",
);
```

Use `options: []` to withdraw. Read the vote ID from `vote.results?.message_id`.
The device status example above now exposes `data.results?.is_business`.
False can mean missing metadata or no login.

The [v10 guide](https://docs.gowaoss.dev/advanced/migrate-to-v10) covers
profile About, group member permissions, status colors and fonts, custom
link previews and chat deletion. For `sendMessage` and `sendLink`, pass
the device ID first, then the idempotency key or `undefined`, then the body.
`ChatApi.deleteChat` removes the account's conversation and local chat history.

## CSV Blast with OpenAPI 10.3.0 or later

Clients generated from this contract include Blast operations on `SendApi`.
Check `GET /app/info` for `results.blast_sends` before using them.
Call `previewBlast(csv, deviceId)` with a CSV `File` to discover column names.
For a full preview, also pass the campaign name, message type, template and
any attachment. Compare `results.sender_ref` with `GET /devices/{device_id}`
before confirming recipient consent. The default device list omits this
field for compatibility with older clients. If either value is missing
or they differ, refresh the device and preview again.

Pass the device ID, idempotency key and matching sender reference as the fourth,
fifth and sixth arguments to `createBlast`. Reuse the key only when retrying
the identical request. Use `listBlastRecipients` to check individual outcomes.

## Chatwoot configuration in v10.6.0

To find or create an inbox for a device, set `auto_create` to true and omit
`inbox_id` in `chatwootUpsertDeviceConfig`. An explicit inbox ID keeps
manual setup. See the [Chatwoot guide](https://docs.gowaoss.dev/integrations/chatwoot#one-inbox-per-device).

## Experimental video calls

Use the SDK for OpenAPI 10.6.0 with a video-capable worker.
Check `results.video_calls` in `GET /app/info` first. Before answering, check
`results.video` and `results.call_id` in `GET /call/status` on the same device.
Leave the test tone off.

For a ringing video offer, call
`calls.answerVoiceCall({ call_id, browser_audio: true, video: true }, deviceId)`.
For outgoing video, use
`calls.startVoiceCall({ target, browser_audio: true, video: true }, deviceId)`.

The SDK handles REST control. Use a separate WebSocket client for
`/call/audio` and `/call/video`. Attach both within 15 seconds using the same
device and call ID. Send each single-use token (`audio_token` or `video_token`)
as its socket's first text message within 5 seconds of opening. Keep the
tokens out of URLs and logs. The optional `received_video_frames` counter
tracks incoming H.264 frames at the server.

## Voice calls in v10.2.0

Use the v10.2.0 client with a compatible server. Check the selected device
with `await new CallApi(config).getVoiceCallStatus("desk")`. The server must have
`WHATSAPP_VOIP_ENABLED=true` for voice control. Send the media token only
with commands for the originating call and device. Real-time audio needs a
WebSocket client. See the [voice guide](https://docs.gowaoss.dev/examples/voice-calls).

## Releases

The GOWA release workflow dispatches this repository with a stable GOWA tag and
its commit SHA. This repository generates the client from that exact tag,
builds and tests the npm tarball in a clean consumer, publishes it, and verifies
an anonymous install of the exact version from the public registry. After that
check passes, the workflow commits the generated TypeScript, package metadata,
and API documentation to `main`. The package manifest records the GOWA release
tag and source commit. Generated file comments report the OpenAPI specification
version, which can differ from the GOWA release version.

Automatic releases skip generation, publishing and source commits when the
OpenAPI version is already represented by the SDK on `main`. Bump
`info.version` in the GOWA OpenAPI file when an API change needs a new SDK.
An hourly workflow also checks the latest stable GOWA release.

For a manual validation, run **Release SDK** with a stable GOWA tag or leave
the tag blank for the latest release. Leave
**Publish to npm** unchecked. To publish or retry, run it on `main` with that
option checked.

The workflow uses [npm Trusted Publishing](https://docs.npmjs.com/trusted-publishers/)
for `@aldinokemal2104/gowa-sdk-node`, bound to GitHub owner `aldinokemal`,
repository `gowa-sdk-node`, and workflow `release.yml`. New versions publish
using GitHub Actions OIDC. If a package version already exists from the same
GOWA tag and the source sync needs recovery, rerun that tag with publishing
enabled to verify the existing npm version and retry the sync.
