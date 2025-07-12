# SendLinkRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**phone** | **string** | Phone number with country code | [optional] [default to undefined]
**link** | **string** | Link to send | [optional] [default to undefined]
**caption** | **string** | Caption to send | [optional] [default to undefined]
**is_forwarded** | **boolean** | Whether this is a forwarded message | [optional] [default to undefined]
**duration** | **number** | Disappearing message duration in seconds (optional) | [optional] [default to undefined]

## Example

```typescript
import { SendLinkRequest } from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const instance: SendLinkRequest = {
    phone,
    link,
    caption,
    is_forwarded,
    duration,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
