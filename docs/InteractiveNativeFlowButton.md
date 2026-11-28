# InteractiveNativeFlowButton


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** |  | [default to undefined]
**params** | **{ [key: string]: any; }** | Maximum 16384 JSON bytes. quick_reply requires display_text and id; cta_url requires display_text and an absolute HTTP(S) url; cta_copy requires display_text and copy_code; cta_call requires display_text and phone_number. single_select requires title and nonempty sections, each with nonempty rows whose id and title are nonempty strings. send_location accepts an object such as {} and must be the sole button in a non-carousel message. All named text parameters must be nonempty strings.  | [default to undefined]

## Example

```typescript
import { InteractiveNativeFlowButton } from '@aldinokemal2104/gowa-sdk-node';

const instance: InteractiveNativeFlowButton = {
    name,
    params,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
