# SendMessageRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**phone** | **string** | Phone number with country code | [optional] [default to undefined]
**message** | **string** | Message to send | [optional] [default to undefined]
**reply_message_id** | **string** | Message ID that you want reply | [optional] [default to undefined]
**is_forwarded** | **boolean** | Whether this is a forwarded message | [optional] [default to undefined]
**duration** | **number** | Disappearing message duration in seconds (optional) | [optional] [default to undefined]
**mentions** | **Array&lt;string&gt;** | List of phone numbers to mention (ghost mentions - no @ required in message text). Use special keyword \&quot;@everyone\&quot; to mention all group participants.  | [optional] [default to undefined]

## Example

```typescript
import { SendMessageRequest } from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const instance: SendMessageRequest = {
    phone,
    message,
    reply_message_id,
    is_forwarded,
    duration,
    mentions,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
