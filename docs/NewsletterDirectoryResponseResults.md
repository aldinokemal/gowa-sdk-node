# NewsletterDirectoryResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**data** | [**Array&lt;Newsletter&gt;**](Newsletter.md) |  | [default to undefined]
**next_cursor** | **string** | Present when has_more is true. Pass this token unchanged to the next request. | [optional] [default to undefined]
**has_more** | **boolean** |  | [default to undefined]

## Example

```typescript
import { NewsletterDirectoryResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: NewsletterDirectoryResponseResults = {
    data,
    next_cursor,
    has_more,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
