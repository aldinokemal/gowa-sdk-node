# VoiceCallResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**call_id** | **string** |  | [optional] [default to undefined]
**peer_jid** | **string** | JID of the other participant | [optional] [default to undefined]
**video** | **boolean** | Whether this call or incoming offer includes video | [optional] [default to false]
**audio_token** | **string** | Only returned on start or answer with browser_audio enabled. Never logged or returned by status. | [optional] [readonly] [default to undefined]
**video_token** | **string** | Only returned on start or answer with video enabled. Send once as the first text message on /call/video. | [optional] [readonly] [default to undefined]
**media_token** | **string** | Returned only on start or answer with media_control enabled. Use as X-Call-Token. | [optional] [readonly] [default to undefined]
**playing** | **boolean** | Audio clip queued or playing | [optional] [default to false]
**recording** | **boolean** | Currently capturing both channels | [optional] [default to false]
**recording_ready** | **boolean** | The completed WAV is available to the media token holder | [optional] [default to false]
**direction** | **string** |  | [optional] [default to undefined]
**state** | **string** | Connecting means acceptance. Active means GOWA has received decoded audio or an H.264 access unit. | [default to undefined]
**received_frames** | **number** | Decoded audio frames delivered after acceptance | [default to undefined]
**received_video_frames** | **number** | Received H.264 access units. This count does not confirm browser decoding or display. | [optional] [default to undefined]
**audio_detected** | **boolean** | A sample exceeded 1% of full scale. Background noise can also trigger this. | [default to undefined]
**details** | [**VoiceCallDetails**](VoiceCallDetails.md) |  | [optional] [default to undefined]

## Example

```typescript
import { VoiceCallResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: VoiceCallResponseResults = {
    call_id,
    peer_jid,
    video,
    audio_token,
    video_token,
    media_token,
    playing,
    recording,
    recording_ready,
    direction,
    state,
    received_frames,
    received_video_frames,
    audio_detected,
    details,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
