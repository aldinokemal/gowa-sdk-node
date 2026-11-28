# UpdateDeviceWebhookRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**webhook_url** | **string** | Custom webhook URL to use for this device. Set to empty string to clear. | [default to undefined]
**webhook_secret** | **string** | Optional secret used to sign payloads for this device webhook. | [optional] [default to undefined]
**webhook_events** | **string** | Optional comma-separated event whitelist for this device webhook. Empty means all events. | [optional] [default to undefined]
**webhook_insecure_skip_verify** | **boolean** | Optional. Skip TLS certificate verification for this device webhook. | [optional] [default to undefined]

## Example

```typescript
import { UpdateDeviceWebhookRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: UpdateDeviceWebhookRequest = {
    webhook_url,
    webhook_secret,
    webhook_events,
    webhook_insecure_skip_verify,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
