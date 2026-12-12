# BlockRequest

Each block or unblock request is a new change. WhatsApp may apply overlapping changes in a different order than you sent them. Send one change at a time for the same device and contact. After a timeout, check the blocklist, following subsequent pages as needed, before retrying the change.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**phone** | **string** | International phone number, phone JID (@s.whatsapp.net), or contact LID (@lid). | [default to undefined]

## Example

```typescript
import { BlockRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: BlockRequest = {
    phone,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
