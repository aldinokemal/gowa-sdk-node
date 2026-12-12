# DeviceWebhookResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**device_id** | **string** |  | [optional] [default to undefined]
**webhook_url** | **string** | Device webhook URLs separated by commas. Empty means global delivery. | [optional] [default to undefined]
**webhook_secret_set** | **boolean** | Whether a device signing secret is configured. Its value is never returned. | [optional] [default to undefined]
**webhook_headers_set** | **boolean** | Whether device-specific headers are configured. Their values are never returned. | [optional] [default to undefined]
**webhook_events** | **string** |  | [optional] [default to undefined]
**webhook_insecure_skip_verify** | **boolean** |  | [optional] [default to undefined]

## Example

```typescript
import { DeviceWebhookResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: DeviceWebhookResponseResults = {
    device_id,
    webhook_url,
    webhook_secret_set,
    webhook_headers_set,
    webhook_events,
    webhook_insecure_skip_verify,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
