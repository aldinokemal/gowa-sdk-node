# ChatMessage


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** | Message ID | [optional] [default to undefined]
**chat_jid** | **string** | Chat JID this message belongs to | [optional] [default to undefined]
**sender_jid** | **string** | Sender JID | [optional] [default to undefined]
**content** | **string** | Message text content | [optional] [default to undefined]
**timestamp** | **string** | Message timestamp | [optional] [default to undefined]
**is_from_me** | **boolean** | Whether this message was sent by the current user | [optional] [default to undefined]
**media_type** | **string** | Type of media (image, video, audio, document, etc.) | [optional] [default to undefined]
**filename** | **string** | Original filename for media messages | [optional] [default to undefined]
**url** | **string** | Media file URL | [optional] [default to undefined]
**file_length** | **number** | File size in bytes for media messages | [optional] [default to undefined]
**created_at** | **string** | Record creation timestamp | [optional] [default to undefined]
**updated_at** | **string** | Record last update timestamp | [optional] [default to undefined]

## Example

```typescript
import { ChatMessage } from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const instance: ChatMessage = {
    id,
    chat_jid,
    sender_jid,
    content,
    timestamp,
    is_from_me,
    media_type,
    filename,
    url,
    file_length,
    created_at,
    updated_at,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
