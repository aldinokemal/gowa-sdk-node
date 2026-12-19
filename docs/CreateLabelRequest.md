# CreateLabelRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** |  | [default to undefined]
**color** | **number** | Index into WhatsApp\&#39;s 20-color label palette. If omitted, creation uses 0 and an update keeps the existing color. | [optional] [default to undefined]

## Example

```typescript
import { CreateLabelRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: CreateLabelRequest = {
    name,
    color,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
