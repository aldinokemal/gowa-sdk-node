# AddDeviceRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**device_id** | **string** | Optional custom device ID. If not provided, one will be generated. | [optional] [default to undefined]
**webhook_url** | **string** | Optional device-specific webhook URL. If set, events for this device will be sent here instead of the global webhook. | [optional] [default to undefined]
**webhook_secret** | **string** | Optional secret used to sign device-specific webhook payloads (HMAC). | [optional] [default to undefined]
**webhook_events** | **string** | Optional comma-separated list of event names to forward to the device-specific webhook. Empty means all events. | [optional] [default to undefined]
**webhook_insecure_skip_verify** | **boolean** | Optional. Skip TLS certificate verification when delivering to the device-specific webhook. | [optional] [default to undefined]

## Example

```typescript
import { AddDeviceRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: AddDeviceRequest = {
    device_id,
    webhook_url,
    webhook_secret,
    webhook_events,
    webhook_insecure_skip_verify,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
