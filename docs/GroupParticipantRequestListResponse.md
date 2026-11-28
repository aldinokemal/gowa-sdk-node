# GroupParticipantRequestListResponse


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**code** | **string** |  | [optional] [default to undefined]
**message** | **string** |  | [optional] [default to undefined]
**results** | [**Array&lt;GroupParticipantRequestItem&gt;**](GroupParticipantRequestItem.md) | Pending join requests for the group (not wrapped in &#x60;data&#x60;). | [optional] [default to undefined]

## Example

```typescript
import { GroupParticipantRequestListResponse } from '@aldinokemal2104/gowa-sdk-node';

const instance: GroupParticipantRequestListResponse = {
    code,
    message,
    results,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
