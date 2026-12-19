import { ChatApi, Configuration } from "@aldinokemal2104/gowa-sdk-node";
import axios from "axios";

async function main() {
  const device = "team%20one";
  const chat = "12025550111@s.whatsapp.net";
  const options = { headers: { "X-Test": "chat" }, timeout: 1234 };
  const list = "/chats?limit=25&offset=0&has_media=false";
  const messages = `/chat/${encodeURIComponent(chat)}/messages?limit=25&offset=0&media_only=false`;
  const expected = [list, messages, list + "&label_id=5&include_labels=true", messages + "&include_labels=false"];
  const client = axios.create({ adapter: async request => {
    const url = new URL(request.url!);
    if (url.pathname + url.search !== expected.shift() ||
        request.headers.get("X-Device-Id") !== device ||
        request.headers.get("X-Test") !== "chat" || request.timeout !== options.timeout) {
      throw new Error("Chat request lost Axios options or sent them as query parameters");
    }
    return { config: request, status: 200, statusText: "OK", headers: {}, data: {} };
  }});
  const api = new ChatApi(new Configuration({ basePath: "https://example.invalid" }), undefined, client);

  // Keep existing callers and new requests on the same strict TypeScript check.
  await api.listChats(device, 25, 0, undefined, false, undefined, options);
  await api.getChatMessages(chat, device, 25, 0, undefined, undefined, false, undefined, undefined, options);
  await api.listChats(device, 25, 0, undefined, false, undefined, "5", true, options);
  await api.getChatMessages(chat, device, 25, 0, undefined, undefined, false, undefined, undefined, false, options);
  if (expected.length) throw new Error("Missing chat requests");
}

void main();
