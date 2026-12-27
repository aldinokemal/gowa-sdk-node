# CallApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**answerVoiceCall**](#answervoicecall) | **POST** /call/answer | Answer a ringing 1:1 voice call (beta)|
|[**controlCallMedia**](#controlcallmedia) | **POST** /call/media | Play audio or control recording on an opted-in call (beta)|
|[**downloadCallRecording**](#downloadcallrecording) | **GET** /call/recording | Download the completed recording as stereo WAV (beta)|
|[**getVoiceCallStatus**](#getvoicecallstatus) | **GET** /call/status | Inspect the current or last ended voice call (beta)|
|[**hangupVoiceCall**](#hangupvoicecall) | **POST** /call/hangup | End an answered call or cancel an outgoing call (beta)|
|[**listCallLogs**](#listcalllogs) | **GET** /call/logs | Get list of call logs|
|[**openCallVideo**](#opencallvideo) | **GET** /call/video | Upgrade to a bidirectional video WebSocket (experimental)|
|[**openVoiceCallAudio**](#openvoicecallaudio) | **GET** /call/audio | Upgrade to a bidirectional voice WebSocket (beta)|
|[**rejectCall**](#rejectcall) | **POST** /call/reject | Reject an incoming call|
|[**startVoiceCall**](#startvoicecall) | **POST** /call/start | Start a 1:1 voice call (beta)|

# **answerVoiceCall**
> VoiceCallResponse answerVoiceCall(answerVoiceCallRequest)

Requires WHATSAPP_VOIP_ENABLED=true. Use the call_id from the selected device\'s call.offer webhook or ringing status. Auto-reject takes precedence when enabled. Match video to the ringing call\'s video flag in /call/status. For a video offer, explicitly set video=true and browser_audio=true and attach both /call/audio and /call/video. 

### Example

```typescript
import {
    CallApi,
    Configuration,
    AnswerVoiceCallRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new CallApi(configuration);

let answerVoiceCallRequest: AnswerVoiceCallRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.answerVoiceCall(
    answerVoiceCallRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **answerVoiceCallRequest** | **AnswerVoiceCallRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**VoiceCallResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Direct voice or video call status for the selected device |  -  |
|**400** | Invalid call ID, incompatible media options or missing device selection |  -  |
|**404** | No matching call on this device |  -  |
|**409** | Device unavailable, call no longer ringing or requested mode does not match the offer |  -  |
|**500** | Could not send the answer |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **controlCallMedia**
> VoiceCallResponse controlCallMedia()

Use the media_token from start or answer with media_control=true. Playback and recording only handle audio, including on video calls. Send play as multipart with one audio upload. Other actions accept JSON or multipart. Recording requires consent=true and starts after acceptance. A completed recording can be discarded even after hangup. 

### Example

```typescript
import {
    CallApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new CallApi(configuration);

let xCallToken: string; //Private media_token issued to this call\'s controller (default to undefined)
let callId: string; // (default to undefined)
let action: string; // (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let audio: File; //Required for play. WAV or MP3, up to 8 MiB and 120 seconds. (optional) (default to undefined)
let consent: boolean; //Must be true for start_recording after everyone agrees. (optional) (default to undefined)

const { status, data } = await apiInstance.controlCallMedia(
    xCallToken,
    callId,
    action,
    xDeviceId,
    audio,
    consent
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xCallToken** | [**string**] | Private media_token issued to this call\&#39;s controller | defaults to undefined|
| **callId** | [**string**] |  | defaults to undefined|
| **action** | [**string**]**Array<&#39;play&#39; &#124; &#39;stop_playback&#39; &#124; &#39;start_recording&#39; &#124; &#39;stop_recording&#39; &#124; &#39;discard_recording&#39;>** |  | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **audio** | [**File**] | Required for play. WAV or MP3, up to 8 MiB and 120 seconds. | (optional) defaults to undefined|
| **consent** | [**boolean**] | Must be true for start_recording after everyone agrees. | (optional) defaults to undefined|


### Return type

**VoiceCallResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data, application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Direct voice or video call status for the selected device |  -  |
|**400** | Invalid action, upload or consent |  -  |
|**404** | No matching call or media token |  -  |
|**409** | Device or call unavailable for this action |  -  |
|**500** | FFmpeg unavailable for playback |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **downloadCallRecording**
> File downloadCallRecording()

The left channel is local audio and the right channel is the peer. One completed recording is held in memory per client for up to 10 minutes. 

### Example

```typescript
import {
    CallApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new CallApi(configuration);

let xCallToken: string; //Private media_token issued to this call\'s controller (default to undefined)
let callId: string; // (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.downloadCallRecording(
    xCallToken,
    callId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xCallToken** | [**string**] | Private media_token issued to this call\&#39;s controller | defaults to undefined|
| **callId** | [**string**] |  | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**File**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: audio/wav


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | 16 kHz PCM16 stereo WAV |  -  |
|**400** | Invalid call ID or missing device selection |  -  |
|**404** | Recording unavailable or wrong token |  -  |
|**409** | Device unavailable |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getVoiceCallStatus**
> VoiceCallResponse getVoiceCallStatus()

Requires WHATSAPP_VOIP_ENABLED=true. Returns idle when no call is known. Check video before answering. Call state and media counters are cleared on device disconnect. Status never includes attach tokens.  Add the optional query `?details=true` to receive `results.details` with the end reason and media counters. 

### Example

```typescript
import {
    CallApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new CallApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.getVoiceCallStatus(
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**VoiceCallResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Direct voice or video call status for the selected device |  -  |
|**400** | Missing device selection or an invalid details value |  -  |
|**409** | Device unavailable for calls |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **hangupVoiceCall**
> VoiceCallResponse hangupVoiceCall(hangupVoiceCallRequest)

Requires WHATSAPP_VOIP_ENABLED=true. Use /call/reject for an unanswered incoming call.

### Example

```typescript
import {
    CallApi,
    Configuration,
    HangupVoiceCallRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new CallApi(configuration);

let hangupVoiceCallRequest: HangupVoiceCallRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.hangupVoiceCall(
    hangupVoiceCallRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **hangupVoiceCallRequest** | **HangupVoiceCallRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**VoiceCallResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Direct voice or video call status for the selected device |  -  |
|**400** | Invalid call ID or missing device selection |  -  |
|**404** | No matching call on this device |  -  |
|**409** | Device unavailable or call cannot be ended in its current state |  -  |
|**500** | Local media stopped but the termination signal failed |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listCallLogs**
> CallLogListResponse listCallLogs()

List the incoming calls recorded for the current device, newest first.  Calls are captured by the `call.offer` handler, so the log covers incoming calls that arrived while the device was connected. Outgoing calls, call duration and answered/ended outcomes are not tracked yet. 

### Example

```typescript
import {
    CallApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new CallApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let limit: number; //Maximum number of matching items to return. (optional) (default to 25)
let offset: number; //Number of matching items to skip. (optional) (default to 0)
let chatJid: string; //Only return calls belonging to this chat JID (optional) (default to undefined)

const { status, data } = await apiInstance.listCallLogs(
    xDeviceId,
    limit,
    offset,
    chatJid
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **limit** | [**number**] | Maximum number of matching items to return. | (optional) defaults to 25|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|
| **chatJid** | [**string**] | Only return calls belonging to this chat JID | (optional) defaults to undefined|


### Return type

**CallLogListResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**401** | Unauthorized |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **openCallVideo**
> openCallVideo()

Use a WebSocket client. Generated HTTP methods only describe the upgrade request and cannot stream video. Requires a start or answer response with video=true and browser_audio=true. Attach within 15 seconds using the same device, call, authentication and trusted origin as /call/audio. Keep the audio socket open. Send the one-use video_token as the first text message within 5 seconds of upgrade. Wait for ready. When GOWA sends the text message keyframe, send a new IDR. After acceptance, send keyframe as text to request a new IDR from the peer. These requests are rate-limited. In both directions each binary message contains one orientation byte (0 to 3 clockwise quarter turns) followed by one H.264 Annex B access unit of at most 184320 bytes. Send at 15 fps after acceptance. Keep the socket open while the camera is paused and respond to WebSocket pings. Closing either socket ends the call. 

### Example

```typescript
import {
    CallApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new CallApi(configuration);

let callId: string; // (default to undefined)
let deviceId: string; //Exact device slot that started or answered this call. With a Device API key, omit this parameter or supply the key\'s slot ID or a JID resolving to it. (optional) (default to undefined)

const { status, data } = await apiInstance.openCallVideo(
    deviceId,
    callId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **callId** | [**string**] |  | defaults to undefined|
| **deviceId** | [**string**] | Exact device slot that started or answered this call. With a Device API key, omit this parameter or supply the key\&#39;s slot ID or a JID resolving to it. | (optional) defaults to undefined|


### Return type

void (empty response body)

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**101** | WebSocket upgraded, waiting for the one-use video token |  -  |
|**400** | Missing call or mismatched device selection |  -  |
|**401** | Authentication required |  -  |
|**403** | Browser origin, device or scopes are not allowed. |  -  |
|**426** | A WebSocket upgrade is required |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **openVoiceCallAudio**
> openVoiceCallAudio()

Requires a start or answer response with browser_audio enabled. Use the dashboard WebSocket authentication and trusted origin rules. Send the one-use audio_token as the first text frame within 5 seconds. After the server replies ready, exchange binary mono PCM at 16 kHz, signed 16-bit little-endian. Send 960 samples (1920 bytes) per message. Closing the audio socket ends the call. See docs/voice-calls.md. 

### Example

```typescript
import {
    CallApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new CallApi(configuration);

let callId: string; // (default to undefined)
let deviceId: string; //Exact device slot that started or answered this call. With a Device API key, omit this parameter or supply the key\'s slot ID or a JID resolving to it. (optional) (default to undefined)

const { status, data } = await apiInstance.openVoiceCallAudio(
    deviceId,
    callId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **callId** | [**string**] |  | defaults to undefined|
| **deviceId** | [**string**] | Exact device slot that started or answered this call. With a Device API key, omit this parameter or supply the key\&#39;s slot ID or a JID resolving to it. | (optional) defaults to undefined|


### Return type

void (empty response body)

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**101** | WebSocket upgraded, waiting for the one-use token |  -  |
|**400** | Missing call or mismatched device selection |  -  |
|**401** | Authentication required |  -  |
|**403** | Browser origin, device or scopes are not allowed. |  -  |
|**426** | A WebSocket upgrade is required |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rejectCall**
> GenericResponse rejectCall(rejectCallRequest)

Programmatically reject a specific incoming call. This endpoint allows selective call rejection based on your application logic (e.g., time-of-day rules, caller whitelists, agent availability).  The call must still be ringing — rejection will fail if the call has already ended or been answered. Skip a `call.offer` with `payload.is_call_ended`, because that call is already over.  This is complementary to the auto-reject feature (`WHATSAPP_AUTO_REJECT_CALL=true`) which rejects all ringing calls globally. Use this API for fine-grained control.  **Required fields from webhook:** - `caller_jid`: Use `payload.from` from the `call.offer` webhook event - `call_id`: Use `payload.call_id` from the `call.offer` webhook event 

### Example

```typescript
import {
    CallApi,
    Configuration,
    RejectCallRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new CallApi(configuration);

let rejectCallRequest: RejectCallRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.rejectCall(
    rejectCallRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **rejectCallRequest** | **RejectCallRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Call rejected successfully |  -  |
|**400** | Bad Request (missing or invalid fields) |  -  |
|**409** | The device is disconnected or not paired (DEVICE_NOT_READY), or the call can no longer be rejected (CALL_STATE_CONFLICT). |  -  |
|**500** | Internal Server Error |  -  |
|**504** | Call rejection unconfirmed (GATEWAY_TIMEOUT). Check that the same call is still ringing before retrying. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **startVoiceCall**
> VoiceCallResponse startVoiceCall(startVoiceCallRequest)

Requires WHATSAPP_VOIP_ENABLED=true and a direct connection. Only one call can run per device. A successful response does not guarantee acceptance or two-way audio. Check /call/status before retrying. When /app/info reports video_calls=true, set video=true and browser_audio=true to start with video. Attach both /call/audio and /call/video. A voice call cannot switch to video later. 

### Example

```typescript
import {
    CallApi,
    Configuration,
    StartVoiceCallRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new CallApi(configuration);

let startVoiceCallRequest: StartVoiceCallRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.startVoiceCall(
    startVoiceCallRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **startVoiceCallRequest** | **StartVoiceCallRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**VoiceCallResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Direct voice or video call status for the selected device |  -  |
|**400** | Invalid target, incompatible media options or missing device selection |  -  |
|**409** | Device busy or requested call mode unavailable |  -  |
|**500** | Could not send the offer |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

