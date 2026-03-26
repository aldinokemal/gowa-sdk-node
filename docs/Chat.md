# Chat


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**jid** | **string** | Chat JID identifier | [optional] [default to undefined]
**name** | **string** | Chat display name | [optional] [default to undefined]
**last_message_time** | **string** | Timestamp of the last message | [optional] [default to undefined]
**ephemeral_expiration** | **number** | Ephemeral message expiration time in seconds (0 &#x3D; disabled) | [optional] [default to undefined]
**created_at** | **string** | Chat creation timestamp | [optional] [default to undefined]
**updated_at** | **string** | Chat last update timestamp | [optional] [default to undefined]
**archived** | **boolean** | Whether the chat is archived | [optional] [default to undefined]

## Example

```typescript
import { Chat } from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const instance: Chat = {
    jid,
    name,
    last_message_time,
    ephemeral_expiration,
    created_at,
    updated_at,
    archived,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
