# NewsletterMessagesResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**data** | [**Array&lt;NewsletterMessage&gt;**](NewsletterMessage.md) |  | [default to undefined]
**next_before** | **number** | Smallest server_id in this nonempty page. Pass as before to continue. Omitted on an empty page. | [optional] [default to undefined]

## Example

```typescript
import { NewsletterMessagesResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: NewsletterMessagesResponseResults = {
    data,
    next_before,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
