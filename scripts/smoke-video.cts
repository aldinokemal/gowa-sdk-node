import { CallApiAxiosParamCreator, Configuration } from "@aldinokemal2104/gowa-sdk-node";

async function main() {
  const calls = CallApiAxiosParamCreator(new Configuration());
  const start = await calls.startVoiceCall({ target: "12025550101", video: true, browser_audio: true }, "desk");
  const answer = await calls.answerVoiceCall({ call_id: "call-1", video: true, browser_audio: true }, "desk");
  for (const [request, path, field, value] of [
    [start, "/call/start", "target", "12025550101"],
    [answer, "/call/answer", "call_id", "call-1"],
  ] as const) {
    const body = JSON.parse(request.options.data);
    if (request.options.method !== "POST" || request.url !== path ||
        request.options.headers?.["X-Device-Id"] !== "desk" || body[field] !== value ||
        body.video !== true || body.browser_audio !== true || body.test_tone) {
      throw new Error("Invalid device-scoped video request");
    }
  }
  const video = await calls.openCallVideo("desk", "call-1");
  if (video.url !== "/call/video?device_id=desk&call_id=call-1") {
    throw new Error("Unexpected video upgrade URL");
  }
}

void main();
