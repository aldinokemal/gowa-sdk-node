# MyListContactsDetailed


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**jid** | **string** | Contact-store key (&#x60;@s.whatsapp.net&#x60; or &#x60;@lid&#x60;), without device part. | [default to undefined]
**lid** | **string** | LID mapped from the phone-number JID by the device\&#39;s LID store; omitted when unknown. | [optional] [default to undefined]
**full_name** | **string** | Name saved in the address book; omitted when blank. | [optional] [default to undefined]
**first_name** | **string** | First name from the address book; omitted when blank. | [optional] [default to undefined]
**push_name** | **string** | The contact\&#39;s own WhatsApp push name; omitted when blank. | [optional] [default to undefined]
**business_name** | **string** | Verified business name; omitted when blank. | [optional] [default to undefined]

## Example

```typescript
import { MyListContactsDetailed } from '@aldinokemal2104/gowa-sdk-node';

const instance: MyListContactsDetailed = {
    jid,
    lid,
    full_name,
    first_name,
    push_name,
    business_name,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
