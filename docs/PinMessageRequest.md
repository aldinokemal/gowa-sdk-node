# PinMessageRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**phone** | **string** | Phone number or group JID of the chat containing the message | [default to undefined]
**duration** | **number** | Requested pin duration in seconds (24 hours, 7 days or 30 days). If omitted, the server uses 604800 (7 days). | [optional] [default to undefined]

## Example

```typescript
import { PinMessageRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: PinMessageRequest = {
    phone,
    duration,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
