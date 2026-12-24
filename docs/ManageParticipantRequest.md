# ManageParticipantRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**group_id** | **string** |  | [optional] [default to undefined]
**participants** | **Array&lt;string&gt;** |  | [optional] [default to undefined]
**send_invite** | **boolean** | Add only (&#x60;POST /group/participants&#x60;). Send a private invite message to each participant whose privacy settings refuse the add. Other participant actions reject it. | [optional] [default to false]
**invite_caption** | **string** | Add only, and requires &#x60;send_invite&#x60;. Invite message text. Defaults to \&quot;You have been invited to join this WhatsApp group.\&quot; | [optional] [default to undefined]

## Example

```typescript
import { ManageParticipantRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: ManageParticipantRequest = {
    group_id,
    participants,
    send_invite,
    invite_caption,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
