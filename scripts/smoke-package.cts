import {
  DeviceApi,
  CallApi,
  CallApiAxiosParamCreator,
  Configuration,
  SendApiAxiosParamCreator,
} from "@aldinokemal2104/gowa-sdk-node";

async function main() {
  const config = new Configuration({basePath: "http://localhost:3000"});
  if (typeof new DeviceApi(config).getDeviceStatus !== "function" ||
      typeof new CallApi(config).listCallLogs !== "function") {
    throw new Error("Expected GOWA device and call APIs to be exported");
  }

  const calls = CallApiAxiosParamCreator(config);
  if ("controlCallMedia" in calls && typeof calls.controlCallMedia === "function") {
    const clip = new File(["fixture"], "test.wav", {type: "audio/wav"});
    const play = await calls.controlCallMedia("token", "call-1", "play", "desk", clip);
    if (play.url !== "/call/media" || play.options.headers?.["X-Device-Id"] !== "desk" ||
        play.options.headers?.["X-Call-Token"] !== "token" ||
        play.options.data.get("call_id") !== "call-1" || play.options.data.get("audio")?.name !== "test.wav") {
      throw new Error("Invalid voice playback request");
    }
  }

  const request = await SendApiAxiosParamCreator(config).sendAudio(
    "test-device", "test-key", "2030-01-01T12:00:00Z", "UTC", "weekly", [1, 3],
  );
  if (request.options.headers?.["Idempotency-Key"] !== "test-key") {
    throw new Error("Expected the send idempotency key in the request headers");
  }
  const data: FormData = request.options.data;
  const weekdays = data.getAll("weekdays");
  if (weekdays.length !== 2 || weekdays[0] !== "1" || weekdays[1] !== "3") {
    throw new Error("Expected two separate multipart weekdays");
  }
}

void main();
