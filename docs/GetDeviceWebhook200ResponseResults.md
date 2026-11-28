# GetDeviceWebhook200ResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**device_id** | **string** | The device ID | [optional] [default to undefined]
**webhook_url** | **string** | The configured webhook URL (empty if not set) | [optional] [default to undefined]
**webhook_secret** | **string** | Secret used to sign payloads for this device webhook | [optional] [default to undefined]
**webhook_events** | **string** | Comma-separated event whitelist for this device webhook | [optional] [default to undefined]
**webhook_insecure_skip_verify** | **boolean** | Whether TLS verification is skipped for this device webhook | [optional] [default to undefined]

## Example

```typescript
import { GetDeviceWebhook200ResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: GetDeviceWebhook200ResponseResults = {
    device_id,
    webhook_url,
    webhook_secret,
    webhook_events,
    webhook_insecure_skip_verify,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
