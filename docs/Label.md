# Label


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  | [default to undefined]
**name** | **string** |  | [default to undefined]
**color** | **number** | Palette index as WhatsApp sends it, not limited to the 0-19 range accepted on requests. | [default to undefined]
**type** | **string** | WhatsApp list type, such as NONE or CUSTOM for labels, PREDEFINED for Business templates, or UNREAD, GROUPS and FAVORITES for built-in chat lists. | [default to undefined]

## Example

```typescript
import { Label } from '@aldinokemal2104/gowa-sdk-node';

const instance: Label = {
    id,
    name,
    color,
    type,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
