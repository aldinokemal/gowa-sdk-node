import { SendApiAxiosParamCreator } from "@aldinokemal2104/gowa-sdk-node";

async function main() {
  const send = SendApiAxiosParamCreator();
  const options = { headers: { "X-Test": "status" }, timeout: 1234 };
  const common = [
    "desk", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined,
    "120363025246125486@g.us", undefined, undefined, undefined, undefined, undefined,
  ] as const;
  const image = [...common, "https://example.invalid/image.jpg", undefined, undefined, undefined, undefined, undefined] as const;
  const video = [...common, "https://example.invalid/video.mp4", undefined, undefined, undefined, undefined, undefined, undefined] as const;

  // Keep positional Axios options out of multipart data for existing clients.
  for (const [request, status, note] of [
    [await send.sendImage(...image, options), null, null],
    [await send.sendVideo(...video, true, options), null, "true"],
    [await send.sendImage(...image, true, options), "true", null],
    [await send.sendVideo(...video, undefined, true, options), "true", null],
  ] as const) {
    const { data, headers, timeout } = request.options;
    if (data.get("as_group_status") !== status || data.get("as_note") !== note ||
        headers?.["X-Test"] !== "status" || timeout !== options.timeout) {
      throw new Error(`Invalid group status, video note or Axios options for ${request.url}`);
    }
  }
}

void main();
