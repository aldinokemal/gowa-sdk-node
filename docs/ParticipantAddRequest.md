# ParticipantAddRequest

Present only for private invitations attempted with send_invite.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**invite_sent** | **boolean** | True when GOWA sent the invite message because the request set &#x60;send_invite&#x60;. | [default to undefined]
**invite_message_id** | **string** |  | [optional] [default to undefined]
**invite_error** | **string** | Why the invite message could not be sent. | [optional] [default to undefined]

## Example

```typescript
import { ParticipantAddRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: ParticipantAddRequest = {
    invite_sent,
    invite_message_id,
    invite_error,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
