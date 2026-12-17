# StartVoiceCallRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**target** | **string** | International phone number, phone JID or LID for one person | [default to undefined]
**test_tone** | **boolean** | Play two short beeps after acceptance. Mutually exclusive with browser_audio and media_control. | [optional] [default to false]
**browser_audio** | **boolean** | Request a one-use audio_token and attach the browser within 15 seconds. Mutually exclusive with test_tone. | [optional] [default to false]
**video** | **boolean** | Request experimental browser video and a separate one-use video_token. Requires video_calls, browser_audio&#x3D;true and test_tone&#x3D;false. Must match the offer when answering. | [optional] [default to false]
**media_control** | **boolean** | Request a private media_token for playback and recording. May be used with browser_audio. | [optional] [default to false]

## Example

```typescript
import { StartVoiceCallRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: StartVoiceCallRequest = {
    target,
    test_tone,
    browser_audio,
    video,
    media_control,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
