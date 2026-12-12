# UserInfoResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**resolved_phone** | **string** | Phone number without the JID suffix when GOWA resolves a contact LID | [optional] [default to undefined]
**resolved_lid** | **string** | Contact LID when a mapping is available | [optional] [default to undefined]
**data** | [**Array&lt;UserInfoResponseResultsDataInner&gt;**](UserInfoResponseResultsDataInner.md) |  | [default to undefined]

## Example

```typescript
import { UserInfoResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: UserInfoResponseResults = {
    resolved_phone,
    resolved_lid,
    data,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
