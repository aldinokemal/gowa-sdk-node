# GroupParticipantRequestItem


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**jid** | **string** | Requester\&#39;s JID; often &#x60;@lid&#x60; until a phone mapping exists locally. | [optional] [default to undefined]
**phone_number** | **string** | Digits from the resolved &#x60;@s.whatsapp.net&#x60; JID when LID→PN mapping is available. Empty when only &#x60;@lid&#x60; is known — the LID user part is not a phone number and must not be shown here.  | [optional] [default to undefined]
**display_name** | **string** | From saved contact, verified business name, or WhatsApp-supplied display (may be omitted when empty). | [optional] [default to undefined]
**requested_at** | **string** |  | [optional] [default to undefined]

## Example

```typescript
import { GroupParticipantRequestItem } from '@aldinokemal2104/gowa-sdk-node';

const instance: GroupParticipantRequestItem = {
    jid,
    phone_number,
    display_name,
    requested_at,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
