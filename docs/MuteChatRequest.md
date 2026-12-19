# MuteChatRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**muted** | **boolean** | Whether to mute (true) or unmute (false) the chat | [default to undefined]
**duration_seconds** | **number** | How long the chat stays muted. Use 28800 for 8 hours, 604800 for 1 week or 0 for always. Omitting this field mutes the chat indefinitely. Ignored when muted is false. | [optional] [default to undefined]

## Example

```typescript
import { MuteChatRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: MuteChatRequest = {
    muted,
    duration_seconds,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
