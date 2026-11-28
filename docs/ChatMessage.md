# ChatMessage


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** | Message ID | [optional] [default to undefined]
**chat_jid** | **string** | Chat JID this message belongs to | [optional] [default to undefined]
**sender_jid** | **string** | Sender JID | [optional] [default to undefined]
**sender_display_name** | **string** | Human-readable sender label resolved dynamically when this response is produced, not stored with the message. For other senders, it prefers the saved contact full name, then the stored contact push name, business name, JID user part, and raw JID. For the active account, it prefers the device display name (falling back to the stored account push name), account JID user part, account JID, sender JID user part, and raw sender JID. A contact rename can therefore change the label returned for historical messages. &#x60;sender_jid&#x60; remains the stable sender identifier. | [optional] [default to undefined]
**content** | **string** | Message text content | [optional] [default to undefined]
**timestamp** | **string** | Message timestamp | [optional] [default to undefined]
**is_from_me** | **boolean** | Whether this message was sent by the current user | [optional] [default to undefined]
**media_type** | **string** | Type of media (image, video, audio, document, etc.). Value &#x60;call&#x60; indicates a stored incoming call log. | [optional] [default to undefined]
**reactions** | [**Array&lt;ChatReaction&gt;**](ChatReaction.md) | Emoji reactions attached to this message | [optional] [default to undefined]
**call_metadata** | **string** | JSON string with call details when media_type is &#x60;call&#x60;. Omitted when not applicable (matches Go json omitempty). | [optional] [default to undefined]
**referral_metadata** | **string** | JSON string with Meta Ads referral/attribution details when the message originated from a Click-to-WhatsApp ad. Omitted when not applicable (matches Go json omitempty). | [optional] [default to undefined]
**context_metadata** | **string** | JSON string containing the replied-to message ID when reply context is known. Captured from live, sent, and history-sync messages. Omitted when no reply context is available, including older stored rows until they are reingested with context. | [optional] [default to undefined]
**filename** | **string** | Original filename for media messages | [optional] [default to undefined]
**url** | **string** | Media file URL | [optional] [default to undefined]
**file_length** | **number** | File size in bytes for media messages | [optional] [default to undefined]
**created_at** | **string** | Record creation timestamp | [optional] [default to undefined]
**updated_at** | **string** | Record last update timestamp | [optional] [default to undefined]

## Example

```typescript
import { ChatMessage } from '@aldinokemal2104/gowa-sdk-node';

const instance: ChatMessage = {
    id,
    chat_jid,
    sender_jid,
    sender_display_name,
    content,
    timestamp,
    is_from_me,
    media_type,
    reactions,
    call_metadata,
    referral_metadata,
    context_metadata,
    filename,
    url,
    file_length,
    created_at,
    updated_at,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
