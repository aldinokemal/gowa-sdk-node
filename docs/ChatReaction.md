# ChatReaction


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**emoji** | **string** | Emoji used in the reaction | [optional] [default to undefined]
**sender_jid** | **string** | JID of the user who reacted | [optional] [default to undefined]
**sender_display_name** | **string** | Human-readable sender label resolved dynamically when this response is produced, not stored with the reaction. For other senders, it prefers the saved contact full name, then the stored contact push name, business name, JID user part, and raw JID. For the active account, it prefers the device display name (falling back to the stored account push name), account JID user part, account JID, sender JID user part, and raw sender JID. A contact rename can therefore change the label returned for historical reactions. &#x60;sender_jid&#x60; remains the stable sender identifier. | [optional] [default to undefined]
**is_from_me** | **boolean** | Whether the reaction was made by the current user | [optional] [default to undefined]
**timestamp** | **string** | When the reaction was received | [optional] [default to undefined]

## Example

```typescript
import { ChatReaction } from '@aldinokemal2104/gowa-sdk-node';

const instance: ChatReaction = {
    emoji,
    sender_jid,
    sender_display_name,
    is_from_me,
    timestamp,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
