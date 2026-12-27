import {
  CallApiAxiosParamCreator, Configuration, DeviceApiAxiosParamCreator, SendApiAxiosParamCreator,
} from "@aldinokemal2104/gowa-sdk-node";

async function main() {
  const basic = { username: "admin", password: "fixture" };
  const config = new Configuration({ ...basic, accessToken: "test-key" });
  const devices = DeviceApiAxiosParamCreator(config);
  const options = { headers: { "X-Test": "private" }, timeout: 1234 };
  const legacy = await devices.listDevices(20, 0, options);
  const scoped = await devices.listDevices(20, 0, true, options);
  if (legacy.url !== "/devices?limit=20&offset=0" ||
      scoped.url !== legacy.url + "&include_api_key_scopes=true" ||
      legacy.options.timeout !== options.timeout || scoped.options.headers?.["X-Test"] !== "private" ||
      legacy.options.auth?.username !== basic.username || legacy.options.headers?.Authorization) {
    throw new Error("Device listing lost Basic Auth or exposed Axios options in the query");
  }

  const keep = await devices.rotateDeviceApiKey("desk");
  const replace = await devices.rotateDeviceApiKey("desk", { scopes: ["whatsapp:read"] });
  if (keep.options.data !== undefined || replace.options.data !== '{"scopes":["whatsapp:read"]}') {
    throw new Error("Rotation must omit the body unless replacing scopes");
  }

  const calls = CallApiAxiosParamCreator(config);
  const audio = await calls.openVoiceCallAudio("desk", "call-1");
  const video = await calls.openCallVideo(undefined, "call-1");
  const fallback = await DeviceApiAxiosParamCreator(new Configuration(basic)).getDeviceStatus("desk");
  if (audio.url !== "/call/audio?device_id=desk&call_id=call-1" || video.url !== "/call/video?call_id=call-1" ||
      audio.options.auth || audio.options.headers?.Authorization !== "Bearer test-key" ||
      fallback.options.auth?.username !== basic.username) {
    throw new Error("Unexpected device authentication or call arguments");
  }

  const send = SendApiAxiosParamCreator(config);
  const args = [
    "desk", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined,
    "12025550101", undefined, undefined, undefined, undefined, undefined, "https://example.invalid/video.mp4",
    undefined, undefined, undefined, 86400, true, undefined,
  ] as const;
  const regular = await send.sendVideo(...args, options);
  const note = await send.sendVideo(...args, true, options);
  if (regular.options.data.has("as_note") || regular.options.data.get("duration") !== "86400" ||
      regular.options.data.get("is_forwarded") !== "true" || regular.options.timeout !== options.timeout ||
      note.options.data.get("as_note") !== "true" || note.options.timeout !== options.timeout) {
    throw new Error("Video note flag displaced existing multipart fields or Axios options");
  }
}

void main();
