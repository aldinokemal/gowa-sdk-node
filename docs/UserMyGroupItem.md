# UserMyGroupItem


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**jid** | **string** |  | [default to undefined]
**name** | **string** |  | [default to undefined]
**participant_count** | **number** |  | [default to undefined]
**created_at** | **string** |  | [default to undefined]
**participants** | [**Array&lt;GroupParticipantItem&gt;**](GroupParticipantItem.md) | Only with &#x60;participants&#x3D;true&#x60;. Omits &#x60;display_name&#x60;. | [optional] [default to undefined]

## Example

```typescript
import { UserMyGroupItem } from '@aldinokemal2104/gowa-sdk-node';

const instance: UserMyGroupItem = {
    jid,
    name,
    participant_count,
    created_at,
    participants,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
