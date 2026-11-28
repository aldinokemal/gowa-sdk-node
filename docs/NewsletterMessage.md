# NewsletterMessage


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**server_id** | **number** |  | [optional] [default to undefined]
**message_id** | **string** |  | [optional] [default to undefined]
**type** | **string** |  | [optional] [default to undefined]
**timestamp** | **string** |  | [optional] [default to undefined]
**views_count** | **number** | Only reported to channel admins; 0 otherwise | [optional] [default to undefined]
**forwards_count** | **number** |  | [optional] [default to undefined]
**reaction_counts** | **{ [key: string]: number; }** |  | [optional] [default to undefined]
**text** | **string** |  | [optional] [default to undefined]

## Example

```typescript
import { NewsletterMessage } from '@aldinokemal2104/gowa-sdk-node';

const instance: NewsletterMessage = {
    server_id,
    message_id,
    type,
    timestamp,
    views_count,
    forwards_count,
    reaction_counts,
    text,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
