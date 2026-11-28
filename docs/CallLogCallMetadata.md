# CallLogCallMetadata


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**call_id** | **string** | Call identifier, also usable with POST /call/reject | [optional] [default to undefined]
**auto_rejected** | **boolean** | Whether the call was rejected by WHATSAPP_AUTO_REJECT_CALL | [optional] [default to undefined]
**remote_platform** | **string** | Caller platform, when reported | [optional] [default to undefined]
**remote_version** | **string** | Caller app version, when reported | [optional] [default to undefined]
**group_jid** | **string** | Group JID for group calls | [optional] [default to undefined]

## Example

```typescript
import { CallLogCallMetadata } from '@aldinokemal2104/gowa-sdk-node';

const instance: CallLogCallMetadata = {
    call_id,
    auto_rejected,
    remote_platform,
    remote_version,
    group_jid,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
