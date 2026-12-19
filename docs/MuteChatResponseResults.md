# MuteChatResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**status** | **string** |  | [optional] [default to undefined]
**message** | **string** |  | [optional] [default to undefined]
**chat_jid** | **string** |  | [optional] [default to undefined]
**muted** | **boolean** |  | [optional] [default to undefined]
**duration_seconds** | **number** |  | [optional] [default to undefined]
**muted_until** | **string** | End of a timed mute. Omitted when the chat is muted always or unmuted. | [optional] [default to undefined]

## Example

```typescript
import { MuteChatResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: MuteChatResponseResults = {
    status,
    message,
    chat_jid,
    muted,
    duration_seconds,
    muted_until,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
