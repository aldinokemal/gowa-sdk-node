# UpdateMessageRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**phone** | **string** | Phone number with country code | [default to undefined]
**message** | **string** | New message to send | [default to undefined]
**link** | **string** | Optional URL. When set, the edit is sent with a rich link preview (title, description, thumbnail) like /send/link. Appended to the message if not already present. On a channel (@newsletter) the edit replaces the whole post, including any image. | [optional] [default to undefined]
**media_type** | **string** | Set when message_id is an image or document message; the edit replaces its caption. WhatsApp ignores a plain-text edit of a media message. Rejected when it differs from the stored message\&#39;s type. Cannot be combined with link. Optional for channels (@newsletter), where an edit copies the original message from one of the channel\&#39;s latest 100 messages and replaces only its text or caption. | [optional] [default to undefined]

## Example

```typescript
import { UpdateMessageRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: UpdateMessageRequest = {
    phone,
    message,
    link,
    media_type,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
