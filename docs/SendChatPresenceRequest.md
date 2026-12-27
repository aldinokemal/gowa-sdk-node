# SendChatPresenceRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**phone** | **string** | Use an international phone number, a phone JID (@s.whatsapp.net), a WhatsApp LID (@lid), or a group JID (@g.us). GOWA keeps explicit LIDs and group JIDs unchanged. For a number or phone JID, GOWA uses the known LID if available and otherwise sends to the phone JID. | [default to undefined]
**action** | **string** | Action to perform - \&quot;start\&quot; shows typing, \&quot;recording\&quot; shows recording audio, \&quot;stop\&quot; clears either one | [default to undefined]

## Example

```typescript
import { SendChatPresenceRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: SendChatPresenceRequest = {
    phone,
    action,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
