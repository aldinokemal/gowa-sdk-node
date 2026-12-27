# DeviceInfo


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  | [optional] [default to undefined]
**phone_number** | **string** |  | [optional] [default to undefined]
**display_name** | **string** |  | [optional] [default to undefined]
**state** | **string** |  | [optional] [default to undefined]
**jid** | **string** |  | [optional] [default to undefined]
**sender_ref** | **string** | Opaque reference to the confirmed sending account in this slot. Matches the full Blast preview and survives restarts. Omitted when the sender is unconfirmed. Deleting the slot invalidates the reference.  | [optional] [default to undefined]
**api_key_scopes** | **Array&lt;string&gt;** |  | [optional] [default to undefined]
**created_at** | **string** | Slot creation time, preserved across server restarts. | [optional] [default to undefined]

## Example

```typescript
import { DeviceInfo } from '@aldinokemal2104/gowa-sdk-node';

const instance: DeviceInfo = {
    id,
    phone_number,
    display_name,
    state,
    jid,
    sender_ref,
    api_key_scopes,
    created_at,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
