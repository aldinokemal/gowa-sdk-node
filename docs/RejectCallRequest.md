# RejectCallRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**caller_jid** | **string** | JID of the caller (from webhook &#x60;payload.from&#x60;) | [default to undefined]
**call_id** | **string** | Unique call identifier (from webhook &#x60;payload.call_id&#x60;) | [default to undefined]

## Example

```typescript
import { RejectCallRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: RejectCallRequest = {
    caller_jid,
    call_id,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
