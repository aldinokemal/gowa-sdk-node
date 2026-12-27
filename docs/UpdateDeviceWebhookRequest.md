# UpdateDeviceWebhookRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**webhook_url** | **string** | Custom webhook URL for this device, or several http(s) URLs separated by commas. Set to empty string to clear. | [optional] [default to undefined]
**webhook_secret** | **string** | Optional secret used to sign payloads for this device webhook. | [optional] [default to undefined]
**webhook_events** | **string** | Optional comma-separated event whitelist for this device webhook. An empty value inherits the global event filter. An empty global filter allows all events except device.qr, which is sent only when listed. | [optional] [default to undefined]
**webhook_insecure_skip_verify** | **boolean** | Optional. Skip TLS certificate verification for this device webhook. | [optional] [default to undefined]
**webhook_headers** | **{ [key: string]: string; }** | Extra headers sent to this device\&#39;s webhook URLs only. Content-Type, Content-Length, Host, Transfer-Encoding, Connection, X-Hub-Signature-256 and X-Webhook-* are refused. | [optional] [default to undefined]

## Example

```typescript
import { UpdateDeviceWebhookRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: UpdateDeviceWebhookRequest = {
    webhook_url,
    webhook_secret,
    webhook_events,
    webhook_insecure_skip_verify,
    webhook_headers,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
