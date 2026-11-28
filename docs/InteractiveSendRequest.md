# InteractiveSendRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**phone** | **string** | Phone number or full individual user or group JID. | [default to undefined]
**body** | **string** | Required nonblank text, maximum 4096 bytes. | [default to undefined]
**footer** | **string** | Maximum 256 bytes. | [optional] [default to undefined]
**buttons** | [**Array&lt;InteractiveNativeFlowButton&gt;**](InteractiveNativeFlowButton.md) |  | [optional] [default to undefined]
**cards** | [**Array&lt;InteractiveCarouselCard&gt;**](InteractiveCarouselCard.md) |  | [optional] [default to undefined]

## Example

```typescript
import { InteractiveSendRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: InteractiveSendRequest = {
    phone,
    body,
    footer,
    buttons,
    cards,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
