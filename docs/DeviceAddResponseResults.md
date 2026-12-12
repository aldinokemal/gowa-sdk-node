# DeviceAddResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  | [optional] [default to undefined]
**display_name** | **string** |  | [optional] [default to undefined]
**state** | **string** |  | [optional] [default to undefined]
**jid** | **string** |  | [optional] [default to undefined]
**created_at** | **string** |  | [optional] [default to undefined]
**webhook_url** | **string** | Device-specific webhook URL echoed when provided on create | [optional] [default to undefined]
**proxy_url** | **string** | Device proxy URL with credentials masked, when configured. | [optional] [default to undefined]
**webhook_secret_set** | **boolean** | Whether a device signing secret is configured. | [optional] [default to undefined]
**webhook_headers_set** | **boolean** | Whether device-specific headers are configured. | [optional] [default to undefined]
**webhook_events** | **string** | Device-specific event whitelist echoed when provided on create | [optional] [default to undefined]
**webhook_insecure_skip_verify** | **boolean** | Device-specific TLS verification setting echoed when provided on create | [optional] [default to undefined]

## Example

```typescript
import { DeviceAddResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: DeviceAddResponseResults = {
    id,
    display_name,
    state,
    jid,
    created_at,
    webhook_url,
    proxy_url,
    webhook_secret_set,
    webhook_headers_set,
    webhook_events,
    webhook_insecure_skip_verify,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
