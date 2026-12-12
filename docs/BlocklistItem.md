# BlocklistItem


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**lid** | **string** | Blocklist entry JID as identified by WhatsApp. This can be a phone JID. | [default to undefined]
**pn** | **string** | Phone JID when supplied by WhatsApp. | [optional] [default to undefined]
**active** | **boolean** | True when WhatsApp explicitly marks the entry active. Null denotes unknown activity because whatsmeow maps both false and a missing attribute to false. Only true confirms an active block. | [default to undefined]

## Example

```typescript
import { BlocklistItem } from '@aldinokemal2104/gowa-sdk-node';

const instance: BlocklistItem = {
    lid,
    pn,
    active,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
