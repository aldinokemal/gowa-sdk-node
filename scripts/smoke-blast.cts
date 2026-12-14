import { Configuration, SendApiAxiosParamCreator } from "@aldinokemal2104/gowa-sdk-node";

async function main() {
  const send = SendApiAxiosParamCreator(new Configuration());
  const csv = new File(["phone,name\n12025550101,Aya\n"], "recipients.csv", {type: "text/csv"});
  const device = "team%20one";
  const preview = await send.previewBlast(csv, device);

  function check(request: typeof preview, method: string, path: string) {
    if (request.options.method !== method || request.url !== path ||
        request.options.headers?.["X-Device-Id"] !== device) {
      throw new Error(`Invalid device-scoped Blast request for ${method} ${path}`);
    }
  }

  check(preview, "POST", "/send/blasts/preview");
  const fields: string[] = [];
  const initial: FormData = preview.options.data;
  initial.forEach((_, key) => fields.push(key));
  if (fields.join() !== "recipients_csv" || initial.get("recipients_csv") !== csv) {
    throw new Error("Expected a CSV-only Blast preview");
  }

  const image = new File(["fixture"], "notice.png", {type: "image/png"});
  const template = "Hello {{name}}";
  const at = "2030-01-01T12:00:00Z";
  const full = await send.previewBlast(csv, device, "Notices", "image", template, 5, at, "UTC", image);
  const create = await send.createBlast(csv, "Notices", "image", device, "blast-key", "sender-ref", template, 5, at, "UTC", image);
  check(full, "POST", "/send/blasts/preview");
  check(create, "POST", "/send/blasts");
  for (const request of [full, create]) {
    const data: FormData = request.options.data;
    if (request.options.headers?.["Content-Type"] !== "multipart/form-data" ||
        data.get("recipients_csv") !== csv || data.get("image") !== image ||
        data.get("name") !== "Notices" || data.get("message_type") !== "image" ||
        data.get("template") !== template || data.get("interval_seconds") !== "5" ||
        data.get("scheduled_at") !== at || data.get("timezone") !== "UTC") {
      throw new Error("Invalid Blast multipart fields");
    }
  }
  if (full.options.data.has("sender_ref") || full.options.headers?.["Idempotency-Key"] ||
      create.options.data.get("sender_ref") !== "sender-ref" ||
      create.options.headers?.["Idempotency-Key"] !== "blast-key") {
    throw new Error("Expected sender reference and idempotency key only on Blast creation");
  }

  check(await send.listBlasts(device, "paused", 10, 20), "GET", "/send/blasts?status=paused&limit=10&offset=20");
  check(await send.listBlastRecipients("job", device, "sent", 10, 20), "GET",
        "/send/blasts/job/recipients?status=sent&limit=10&offset=20");
  check(await send.getBlast("job", device), "GET", "/send/blasts/job");
  check(await send.pauseBlast("job", device), "POST", "/send/blasts/job/pause");
  check(await send.resumeBlast("job", device), "POST", "/send/blasts/job/resume");
  check(await send.cancelBlast("job", device), "POST", "/send/blasts/job/cancel");
}

void main();
