import {
  Configuration, GroupApi, GroupApiAxiosParamCreator, GroupApiFactory, GroupApiFp, GroupApiInterface,
} from "@aldinokemal2104/gowa-sdk-node";
import axios from "axios";

async function main() {
  const device = "team%20one";
  const body = { group_id: "120363025246125486@g.us", participants: ["12025550101"] };
  const options = { headers: { "X-Test": "group" }, timeout: 1234 };
  const sent: string[] = [];
  const client = axios.create({ adapter: async request => {
    sent.push(JSON.stringify([
      request.method, request.url, request.headers.get("X-Device-Id"), request.headers.get("Idempotency-Key"),
      request.headers.get("X-Test"), request.timeout, request.data,
    ]));
    return { config: request, status: 200, statusText: "OK", headers: {}, data: {} };
  }});
  const expected = (key?: string, test?: string, timeout = 0) => JSON.stringify([
    "post", "https://example.invalid/group/participants", device, key, test, timeout, JSON.stringify(body),
  ]);

  const config = new Configuration({ basePath: "https://example.invalid" });
  const api = new GroupApi(config, undefined, client);
  const contract: GroupApiInterface = api;
  const factory = GroupApiFactory(config, undefined, client);
  const fp = GroupApiFp(config);
  const build = GroupApiAxiosParamCreator(config);

  // Keep the 10.8 order and the 10.9 order on the same strict TypeScript check.
  await api.addParticipantToGroup(device, body, options);
  await api.addParticipantToGroup(device, undefined, body, options);
  await contract.addParticipantToGroup(device, body, options);
  await contract.addParticipantToGroup(device, undefined, body, options);
  await factory.addParticipantToGroup(device, body, options);
  await factory.addParticipantToGroup(device, undefined, body, options);
  await (await fp.addParticipantToGroup(device, body, options))(client, config.basePath);
  await (await fp.addParticipantToGroup(device, undefined, body, options))(client, config.basePath);
  if (sent.length !== 8 || sent.some(request => request !== expected(undefined, "group", 1234))) {
    throw new Error("Adding participants lost the body or Axios options");
  }
  if (JSON.stringify(await build.addParticipantToGroup(device, body, options)) !==
      JSON.stringify(await build.addParticipantToGroup(device, undefined, body, options))) {
    throw new Error("The two argument orders build different requests");
  }

  await api.addParticipantToGroup(device, body);
  await api.addParticipantToGroup(device, "add-1", body);
  await api.addParticipantToGroup(device, "add-1", body, options);
  if (sent[8] !== expected() || sent[9] !== expected("add-1") || sent[10] !== expected("add-1", "group", 1234)) {
    throw new Error("Invalid idempotency key when adding participants");
  }
}

void main();
