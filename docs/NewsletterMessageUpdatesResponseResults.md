# NewsletterMessageUpdatesResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**data** | [**Array&lt;NewsletterMessage&gt;**](NewsletterMessage.md) |  | [default to undefined]
**next_after** | **number** | Largest server_id in this nonempty page. Pass as after with the original since filter to continue. Omitted on an empty page. | [optional] [default to undefined]

## Example

```typescript
import { NewsletterMessageUpdatesResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: NewsletterMessageUpdatesResponseResults = {
    data,
    next_after,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
