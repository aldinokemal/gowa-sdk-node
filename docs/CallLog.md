# CallLog


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** | Stored record identifier (&#x60;call:&#x60; prefix plus the call id) | [optional] [default to undefined]
**chat_jid** | **string** | Chat the call belongs to (group JID for group calls) | [optional] [default to undefined]
**sender_jid** | **string** | JID of the caller | [optional] [default to undefined]
**timestamp** | **string** | When the call offer was received | [optional] [default to undefined]
**is_from_me** | **boolean** | Always false today; only incoming calls are recorded | [optional] [default to undefined]
**call_metadata** | [**CallLogCallMetadata**](CallLogCallMetadata.md) |  | [optional] [default to undefined]

## Example

```typescript
import { CallLog } from '@aldinokemal2104/gowa-sdk-node';

const instance: CallLog = {
    id,
    chat_jid,
    sender_jid,
    timestamp,
    is_from_me,
    call_metadata,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
