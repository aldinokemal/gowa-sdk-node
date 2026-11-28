# AppStatus200ResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**is_connected** | **boolean** | Whether the device is connected to WhatsApp servers | [optional] [default to undefined]
**is_logged_in** | **boolean** | Whether the device is logged in to WhatsApp | [optional] [default to undefined]
**device_id** | **string** | Session ID registered via POST /devices | [optional] [default to undefined]
**jid** | **string** | WhatsApp JID of the logged-in account (empty until login) | [optional] [default to undefined]

## Example

```typescript
import { AppStatus200ResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: AppStatus200ResponseResults = {
    is_connected,
    is_logged_in,
    device_id,
    jid,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
