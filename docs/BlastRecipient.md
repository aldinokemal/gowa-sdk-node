# BlastRecipient


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**row** | **number** | The physical CSV line where the row starts. | [default to undefined]
**phone** | **string** | International phone number normalized to digits. | [default to undefined]
**message** | **string** | Rendered message or caption. | [default to undefined]
**status** | [**BlastRecipientStatus**](BlastRecipientStatus.md) |  | [default to undefined]
**message_id** | **string** | WhatsApp message ID, when available. | [optional] [default to undefined]
**last_error** | **string** | Most recent recipient error, when present. | [optional] [default to undefined]
**sent_at** | **string** | UTC time on the GOWA server when the send finished with a WhatsApp acknowledgement. Only present for &#x60;sent&#x60; rows. Delivery and read receipts are separate. | [optional] [default to undefined]

## Example

```typescript
import { BlastRecipient } from '@aldinokemal2104/gowa-sdk-node';

const instance: BlastRecipient = {
    row,
    phone,
    message,
    status,
    message_id,
    last_error,
    sent_at,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
