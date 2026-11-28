# GroupParticipantItem


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**jid** | **string** |  | [optional] [default to undefined]
**phone_number** | **string** | Phone digits of the participant, from the resolved &#x60;@s.whatsapp.net&#x60; JID or the phone number in the group response. Empty when only &#x60;@lid&#x60; is known — the LID user part is not a phone number.  | [optional] [default to undefined]
**lid** | **string** |  | [optional] [default to undefined]
**display_name** | **string** |  | [optional] [default to undefined]
**is_admin** | **boolean** |  | [optional] [default to undefined]
**is_super_admin** | **boolean** |  | [optional] [default to undefined]

## Example

```typescript
import { GroupParticipantItem } from '@aldinokemal2104/gowa-sdk-node';

const instance: GroupParticipantItem = {
    jid,
    phone_number,
    lid,
    display_name,
    is_admin,
    is_super_admin,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
