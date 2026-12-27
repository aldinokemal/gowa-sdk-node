# VoiceCallDetails

Only returned by GET /call/status with details=true. Absent while idle.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**end_reason** | **string** | Why the call ended. Set once it has ended. Treat a new value like unknown. Known values are local_hangup, local_reject, no_answer, no_media, browser_disconnected, signaling_failed, worker_failed, peer_ended, declined, server_error, relay_refused, relay_timeout, media_lost, unsupported_media and unknown.  | [optional] [default to undefined]
**end_code** | **string** | WhatsApp\&#39;s own reason or error code, when there is one | [optional] [default to undefined]
**media** | [**VoiceCallDetailsMedia**](VoiceCallDetailsMedia.md) |  | [optional] [default to undefined]

## Example

```typescript
import { VoiceCallDetails } from '@aldinokemal2104/gowa-sdk-node';

const instance: VoiceCallDetails = {
    end_reason,
    end_code,
    media,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
