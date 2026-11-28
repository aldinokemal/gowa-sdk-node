# DeviceResponseResultsInner


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** |  | [optional] [default to undefined]
**device** | **string** | Session ID registered via POST /devices (stable across restarts) | [optional] [default to undefined]
**jid** | **string** | WhatsApp JID of the logged-in account (empty until login) | [optional] [default to undefined]

## Example

```typescript
import { DeviceResponseResultsInner } from '@aldinokemal2104/gowa-sdk-node';

const instance: DeviceResponseResultsInner = {
    name,
    device,
    jid,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
