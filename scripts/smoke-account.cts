import { AppApi, Configuration, NewsletterApi, UserApi } from "@aldinokemal2104/gowa-sdk-node";
import axios from "axios";

async function main() {
  const basePath = "https://example.invalid";
  const config = new Configuration({ basePath });
  const device = "team%20one";
  const channel = { name: "Store updates", description: "Weekly news" };
  const id = "120363024512399999@newsletter";
  const requests = [
    ["get", "/app/info", undefined, { remove_avatar: true, newsletter_management: true }],
    ["delete", "/user/avatar", undefined],
    ["post", "/newsletter/create", channel, { id }],
    ["post", "/newsletter/mute", { newsletter_id: id }],
    ["post", "/newsletter/unmute", { newsletter_id: id }],
  ] as const;
  let index = 0;
  const client = axios.create({ adapter: async request => {
    const [method, path, body, results] = requests[index++];
    if (request.method !== method || request.url !== basePath + path ||
        request.headers.get("X-Device-Id") !== (path === "/app/info" ? undefined : device) ||
        request.data !== JSON.stringify(body)) {
      throw new Error(`Invalid device-scoped request for ${method} ${path}`);
    }
    return {
      config: request, status: 200, statusText: "OK", headers: {},
      data: JSON.stringify({ code: "SUCCESS", results }),
    };
  }});

  const { data: info } = await new AppApi(config, undefined, client).appInfo();
  if (!info.results?.remove_avatar || !info.results.newsletter_management) {
    throw new Error("Missing account capabilities");
  }
  await new UserApi(config, undefined, client).userRemoveAvatar(device);
  const newsletters = new NewsletterApi(config, undefined, client);
  const { data } = await newsletters.createNewsletter(channel, device);
  if (data.results?.id !== id) throw new Error("Missing created channel ID");
  await newsletters.muteNewsletter({ newsletter_id: data.results.id }, device);
  await newsletters.unmuteNewsletter({ newsletter_id: data.results.id }, device);
  if (index !== requests.length) throw new Error("Missing account request");
}

void main();
