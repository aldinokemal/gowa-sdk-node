# DeviceStatusResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**device_id** | **string** |  | [optional] [default to undefined]
**is_connected** | **boolean** |  | [optional] [default to undefined]
**is_logged_in** | **boolean** |  | [optional] [default to undefined]
**jid** | **string** | WhatsApp JID of the paired account; empty until the device is paired | [optional] [default to undefined]

## Example

```typescript
import { DeviceStatusResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: DeviceStatusResponseResults = {
    device_id,
    is_connected,
    is_logged_in,
    jid,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
