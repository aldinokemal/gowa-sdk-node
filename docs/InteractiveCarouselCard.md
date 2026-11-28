# InteractiveCarouselCard


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**title** | **string** | Maximum 256 bytes. | [optional] [default to undefined]
**body** | **string** | Required nonblank text, maximum 4096 bytes. | [default to undefined]
**footer** | **string** | Maximum 256 bytes. | [optional] [default to undefined]
**image_base64** | **string** | Optional raw standard base64 JPEG or PNG, without a data URL prefix. Maximum 2800000 encoded characters and 2000000 decoded bytes, also subject to the configured image limit. Maximum 4096 pixels per side. Resized, JPEG-encoded, thumbnailed, and uploaded before sending.  | [optional] [default to undefined]
**buttons** | [**Array&lt;InteractiveNativeFlowButton&gt;**](InteractiveNativeFlowButton.md) |  | [default to undefined]

## Example

```typescript
import { InteractiveCarouselCard } from '@aldinokemal2104/gowa-sdk-node';

const instance: InteractiveCarouselCard = {
    title,
    body,
    footer,
    image_base64,
    buttons,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
