# SendApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**cancelScheduledSend**](#cancelscheduledsend) | **POST** /send/schedules/{schedule_id}/cancel | Cancel a scheduled send|
|[**getScheduledSend**](#getscheduledsend) | **GET** /send/schedules/{schedule_id} | Get a scheduled send|
|[**listScheduledSends**](#listscheduledsends) | **GET** /send/schedules | List scheduled sends|
|[**pauseScheduledSend**](#pausescheduledsend) | **POST** /send/schedules/{schedule_id}/pause | Pause a scheduled send|
|[**resumeScheduledSend**](#resumescheduledsend) | **POST** /send/schedules/{schedule_id}/resume | Resume a paused scheduled send|
|[**sendAudio**](#sendaudio) | **POST** /send/audio | Send Audio|
|[**sendChatPresence**](#sendchatpresence) | **POST** /send/chat-presence | Send chat presence (typing indicator)|
|[**sendContact**](#sendcontact) | **POST** /send/contact | Send Contact|
|[**sendFile**](#sendfile) | **POST** /send/file | Send File|
|[**sendImage**](#sendimage) | **POST** /send/image | Send Image|
|[**sendInteractive**](#sendinteractive) | **POST** /send/interactive | Send an experimental interactive message|
|[**sendLink**](#sendlink) | **POST** /send/link | Send Link|
|[**sendLocation**](#sendlocation) | **POST** /send/location | Send Location|
|[**sendMessage**](#sendmessage) | **POST** /send/message | Send Message|
|[**sendPoll**](#sendpoll) | **POST** /send/poll | Send Poll / Vote|
|[**sendPresence**](#sendpresence) | **POST** /send/presence | Send presence status|
|[**sendSticker**](#sendsticker) | **POST** /send/sticker | Send Sticker|
|[**sendVideo**](#sendvideo) | **POST** /send/video | Send Video|

# **cancelScheduledSend**
> GenericResponse cancelScheduledSend()

Cancels an active, paused, or failed schedule so it never sends again. Its stored media is removed.

### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let scheduleId: string; //Schedule ID returned as `schedule_id` by a scheduled send (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.cancelScheduledSend(
    scheduleId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **scheduleId** | [**string**] | Schedule ID returned as &#x60;schedule_id&#x60; by a scheduled send | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request (the schedule is running, completed, or already cancelled) |  -  |
|**404** | Schedule not found for this device |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getScheduledSend**
> ScheduleResponse getScheduledSend()


### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let scheduleId: string; //Schedule ID returned as `schedule_id` by a scheduled send (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.getScheduledSend(
    scheduleId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **scheduleId** | [**string**] | Schedule ID returned as &#x60;schedule_id&#x60; by a scheduled send | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**ScheduleResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**404** | Schedule not found for this device |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listScheduledSends**
> ScheduleListResponse listScheduledSends()

Lists the device\'s scheduled sends. Upcoming schedules come first (soonest next run first), followed by finished ones, newest first.

### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let status: 'active' | 'running' | 'paused' | 'completed' | 'failed' | 'cancelled'; //Only schedules in this status (optional) (default to undefined)
let search: string; //Match the recipient or the message text (optional) (default to undefined)
let messageType: 'text' | 'image' | 'file' | 'video' | 'audio' | 'sticker' | 'contact' | 'link' | 'location' | 'poll' | 'forward'; //Only this kind of scheduled send (optional) (default to undefined)
let limit: number; //Maximum number of matching items to return. (optional) (default to 25)
let offset: number; //Number of matching items to skip. (optional) (default to 0)

const { status, data } = await apiInstance.listScheduledSends(
    xDeviceId,
    status,
    search,
    messageType,
    limit,
    offset
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **status** | [**&#39;active&#39; | &#39;running&#39; | &#39;paused&#39; | &#39;completed&#39; | &#39;failed&#39; | &#39;cancelled&#39;**]**Array<&#39;active&#39; &#124; &#39;running&#39; &#124; &#39;paused&#39; &#124; &#39;completed&#39; &#124; &#39;failed&#39; &#124; &#39;cancelled&#39;>** | Only schedules in this status | (optional) defaults to undefined|
| **search** | [**string**] | Match the recipient or the message text | (optional) defaults to undefined|
| **messageType** | [**&#39;text&#39; | &#39;image&#39; | &#39;file&#39; | &#39;video&#39; | &#39;audio&#39; | &#39;sticker&#39; | &#39;contact&#39; | &#39;link&#39; | &#39;location&#39; | &#39;poll&#39; | &#39;forward&#39;**]**Array<&#39;text&#39; &#124; &#39;image&#39; &#124; &#39;file&#39; &#124; &#39;video&#39; &#124; &#39;audio&#39; &#124; &#39;sticker&#39; &#124; &#39;contact&#39; &#124; &#39;link&#39; &#124; &#39;location&#39; &#124; &#39;poll&#39; &#124; &#39;forward&#39;>** | Only this kind of scheduled send | (optional) defaults to undefined|
| **limit** | [**number**] | Maximum number of matching items to return. | (optional) defaults to 25|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|


### Return type

**ScheduleListResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request (e.g. unknown status or message_type, limit or offset out of range) |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pauseScheduledSend**
> GenericResponse pauseScheduledSend()

Stops an active schedule from sending until it is resumed. Only an active schedule can be paused.

### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let scheduleId: string; //Schedule ID returned as `schedule_id` by a scheduled send (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.pauseScheduledSend(
    scheduleId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **scheduleId** | [**string**] | Schedule ID returned as &#x60;schedule_id&#x60; by a scheduled send | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request (the schedule is not active) |  -  |
|**404** | Schedule not found for this device |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **resumeScheduledSend**
> GenericResponse resumeScheduledSend()

Makes a paused schedule active again. Only a paused schedule can be resumed. A recurring schedule whose next run passed while paused continues at its next slot, or completes if none is left; an overdue one-time schedule sends right away.

### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let scheduleId: string; //Schedule ID returned as `schedule_id` by a scheduled send (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.resumeScheduledSend(
    scheduleId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **scheduleId** | [**string**] | Schedule ID returned as &#x60;schedule_id&#x60; by a scheduled send | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request (the schedule is not paused) |  -  |
|**404** | Schedule not found for this device |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendAudio**
> SendResponse sendAudio()


### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let idempotencyKey: string; //Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
let scheduledAt: string; //RFC3339 time of the first send. Must be in the future. The first send always happens at this time, even if it falls outside `weekdays` or `day_of_month`; those set the repeats that follow. (optional) (default to undefined)
let timezone: string; //IANA timezone used to compute recurring runs. Required when scheduled_at is set. (optional) (default to undefined)
let recurrence: string; //How often to repeat the send (optional) (default to 'once')
let weekdays: Array<number>; //Days to send on, 0=Sunday through 6=Saturday. Required when recurrence is weekly. (optional) (default to undefined)
let dayOfMonth: number; //Day of the month to send on, clamped to the month\\\'s last day. Required when recurrence is monthly. (optional) (default to undefined)
let endAt: string; //Recurring only. No sends happen after this time; must be after scheduled_at. (optional) (default to undefined)
let occurrenceLimit: number; //Recurring only. Stop after this many sends. (optional) (default to undefined)
let phone: string; //Phone number with country code (optional) (default to undefined)
let audio: File; //Audio to send (optional) (default to undefined)
let audioUrl: string; //Supply exactly one of `audio` or `audio_url`. The URL must use HTTP or HTTPS. Both sources use the `max_file_size` limit from `/app/info`. (optional) (default to undefined)
let ptt: boolean; //Send as a WhatsApp voice note. When true, ffmpeg is required to transcode to OGG Opus. (optional) (default to undefined)
let replyMessageId: string; //Message ID that you want reply (optional) (default to undefined)
let isForwarded: boolean; //Whether this is a forwarded message (optional) (default to undefined)
let duration: number; //Disappearing message duration in seconds. Allowed values: 0 (no expiry), 86400 (24h), 604800 (7d), 7776000 (90d). (optional) (default to undefined)

const { status, data } = await apiInstance.sendAudio(
    xDeviceId,
    idempotencyKey,
    scheduledAt,
    timezone,
    recurrence,
    weekdays,
    dayOfMonth,
    endAt,
    occurrenceLimit,
    phone,
    audio,
    audioUrl,
    ptt,
    replyMessageId,
    isForwarded,
    duration
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|
| **scheduledAt** | [**string**] | RFC3339 time of the first send. Must be in the future. The first send always happens at this time, even if it falls outside &#x60;weekdays&#x60; or &#x60;day_of_month&#x60;; those set the repeats that follow. | (optional) defaults to undefined|
| **timezone** | [**string**] | IANA timezone used to compute recurring runs. Required when scheduled_at is set. | (optional) defaults to undefined|
| **recurrence** | [**string**]**Array<&#39;once&#39; &#124; &#39;daily&#39; &#124; &#39;weekly&#39; &#124; &#39;monthly&#39;>** | How often to repeat the send | (optional) defaults to 'once'|
| **weekdays** | **Array&lt;number&gt;** | Days to send on, 0&#x3D;Sunday through 6&#x3D;Saturday. Required when recurrence is weekly. | (optional) defaults to undefined|
| **dayOfMonth** | [**number**] | Day of the month to send on, clamped to the month\\\&#39;s last day. Required when recurrence is monthly. | (optional) defaults to undefined|
| **endAt** | [**string**] | Recurring only. No sends happen after this time; must be after scheduled_at. | (optional) defaults to undefined|
| **occurrenceLimit** | [**number**] | Recurring only. Stop after this many sends. | (optional) defaults to undefined|
| **phone** | [**string**] | Phone number with country code | (optional) defaults to undefined|
| **audio** | [**File**] | Audio to send | (optional) defaults to undefined|
| **audioUrl** | [**string**] | Supply exactly one of &#x60;audio&#x60; or &#x60;audio_url&#x60;. The URL must use HTTP or HTTPS. Both sources use the &#x60;max_file_size&#x60; limit from &#x60;/app/info&#x60;. | (optional) defaults to undefined|
| **ptt** | [**boolean**] | Send as a WhatsApp voice note. When true, ffmpeg is required to transcode to OGG Opus. | (optional) defaults to undefined|
| **replyMessageId** | [**string**] | Message ID that you want reply | (optional) defaults to undefined|
| **isForwarded** | [**boolean**] | Whether this is a forwarded message | (optional) defaults to undefined|
| **duration** | [**number**] | Disappearing message duration in seconds. Allowed values: 0 (no expiry), 86400 (24h), 604800 (7d), 7776000 (90d). | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendChatPresence**
> SendResponse sendChatPresence(sendChatPresenceRequest)

Send typing indicator to start or stop showing that you are composing a message. Presence cannot be scheduled; schedule fields (scheduled_at, timezone, recurrence, ...) are rejected with 400.

### Example

```typescript
import {
    SendApi,
    Configuration,
    SendChatPresenceRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let sendChatPresenceRequest: SendChatPresenceRequest; //
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.sendChatPresence(
    sendChatPresenceRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendChatPresenceRequest** | **SendChatPresenceRequest**|  | |
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendContact**
> SendResponse sendContact()


### Example

```typescript
import {
    SendApi,
    Configuration,
    SendContactRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let idempotencyKey: string; //Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
let sendContactRequest: SendContactRequest; // (optional)

const { status, data } = await apiInstance.sendContact(
    xDeviceId,
    idempotencyKey,
    sendContactRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendContactRequest** | **SendContactRequest**|  | |
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendFile**
> SendResponse sendFile()


### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let idempotencyKey: string; //Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
let scheduledAt: string; //RFC3339 time of the first send. Must be in the future. The first send always happens at this time, even if it falls outside `weekdays` or `day_of_month`; those set the repeats that follow. (optional) (default to undefined)
let timezone: string; //IANA timezone used to compute recurring runs. Required when scheduled_at is set. (optional) (default to undefined)
let recurrence: string; //How often to repeat the send (optional) (default to 'once')
let weekdays: Array<number>; //Days to send on, 0=Sunday through 6=Saturday. Required when recurrence is weekly. (optional) (default to undefined)
let dayOfMonth: number; //Day of the month to send on, clamped to the month\\\'s last day. Required when recurrence is monthly. (optional) (default to undefined)
let endAt: string; //Recurring only. No sends happen after this time; must be after scheduled_at. (optional) (default to undefined)
let occurrenceLimit: number; //Recurring only. Stop after this many sends. (optional) (default to undefined)
let phone: string; //Phone number with country code (optional) (default to undefined)
let caption: string; //Caption to send (optional) (default to undefined)
let mentions: Array<string>; //List of phone numbers to mention (ghost mentions - no @ required in caption). `@phone` in the caption is also mentioned. Use special keyword \\\"@everyone\\\" to mention all group participants. Send one `mentions` form field per entry.  (optional) (default to undefined)
let replyMessageId: string; //Message ID that you want reply (optional) (default to undefined)
let file: File; //File to send (optional) (default to undefined)
let fileUrl: string; //Supply exactly one of `file` or `file_url`. The URL must use HTTP or HTTPS. Both sources use the `max_file_size` limit from `/app/info`. (optional) (default to undefined)
let isForwarded: boolean; //Whether this is a forwarded message (optional) (default to undefined)
let duration: number; //Disappearing message duration in seconds. Allowed values: 0 (no expiry), 86400 (24h), 604800 (7d), 7776000 (90d). (optional) (default to undefined)

const { status, data } = await apiInstance.sendFile(
    xDeviceId,
    idempotencyKey,
    scheduledAt,
    timezone,
    recurrence,
    weekdays,
    dayOfMonth,
    endAt,
    occurrenceLimit,
    phone,
    caption,
    mentions,
    replyMessageId,
    file,
    fileUrl,
    isForwarded,
    duration
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|
| **scheduledAt** | [**string**] | RFC3339 time of the first send. Must be in the future. The first send always happens at this time, even if it falls outside &#x60;weekdays&#x60; or &#x60;day_of_month&#x60;; those set the repeats that follow. | (optional) defaults to undefined|
| **timezone** | [**string**] | IANA timezone used to compute recurring runs. Required when scheduled_at is set. | (optional) defaults to undefined|
| **recurrence** | [**string**]**Array<&#39;once&#39; &#124; &#39;daily&#39; &#124; &#39;weekly&#39; &#124; &#39;monthly&#39;>** | How often to repeat the send | (optional) defaults to 'once'|
| **weekdays** | **Array&lt;number&gt;** | Days to send on, 0&#x3D;Sunday through 6&#x3D;Saturday. Required when recurrence is weekly. | (optional) defaults to undefined|
| **dayOfMonth** | [**number**] | Day of the month to send on, clamped to the month\\\&#39;s last day. Required when recurrence is monthly. | (optional) defaults to undefined|
| **endAt** | [**string**] | Recurring only. No sends happen after this time; must be after scheduled_at. | (optional) defaults to undefined|
| **occurrenceLimit** | [**number**] | Recurring only. Stop after this many sends. | (optional) defaults to undefined|
| **phone** | [**string**] | Phone number with country code | (optional) defaults to undefined|
| **caption** | [**string**] | Caption to send | (optional) defaults to undefined|
| **mentions** | **Array&lt;string&gt;** | List of phone numbers to mention (ghost mentions - no @ required in caption). &#x60;@phone&#x60; in the caption is also mentioned. Use special keyword \\\&quot;@everyone\\\&quot; to mention all group participants. Send one &#x60;mentions&#x60; form field per entry.  | (optional) defaults to undefined|
| **replyMessageId** | [**string**] | Message ID that you want reply | (optional) defaults to undefined|
| **file** | [**File**] | File to send | (optional) defaults to undefined|
| **fileUrl** | [**string**] | Supply exactly one of &#x60;file&#x60; or &#x60;file_url&#x60;. The URL must use HTTP or HTTPS. Both sources use the &#x60;max_file_size&#x60; limit from &#x60;/app/info&#x60;. | (optional) defaults to undefined|
| **isForwarded** | [**boolean**] | Whether this is a forwarded message | (optional) defaults to undefined|
| **duration** | [**number**] | Disappearing message duration in seconds. Allowed values: 0 (no expiry), 86400 (24h), 604800 (7d), 7776000 (90d). | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendImage**
> SendResponse sendImage()


### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let idempotencyKey: string; //Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
let scheduledAt: string; //RFC3339 time of the first send. Must be in the future. The first send always happens at this time, even if it falls outside `weekdays` or `day_of_month`; those set the repeats that follow. (optional) (default to undefined)
let timezone: string; //IANA timezone used to compute recurring runs. Required when scheduled_at is set. (optional) (default to undefined)
let recurrence: string; //How often to repeat the send (optional) (default to 'once')
let weekdays: Array<number>; //Days to send on, 0=Sunday through 6=Saturday. Required when recurrence is weekly. (optional) (default to undefined)
let dayOfMonth: number; //Day of the month to send on, clamped to the month\\\'s last day. Required when recurrence is monthly. (optional) (default to undefined)
let endAt: string; //Recurring only. No sends happen after this time; must be after scheduled_at. (optional) (default to undefined)
let occurrenceLimit: number; //Recurring only. Stop after this many sends. (optional) (default to undefined)
let phone: string; //Phone number with country code (optional) (default to undefined)
let caption: string; //Caption to send (optional) (default to undefined)
let mentions: Array<string>; //List of phone numbers to mention (ghost mentions - no @ required in caption). `@phone` in the caption is also mentioned. Use special keyword \\\"@everyone\\\" to mention all group participants. Send one `mentions` form field per entry.  (optional) (default to undefined)
let replyMessageId: string; //Message ID that you want reply (optional) (default to undefined)
let viewOnce: boolean; //View once (optional) (default to undefined)
let image: File; //Image to send (optional) (default to undefined)
let imageUrl: string; //Supply exactly one of `image` or `image_url`. The URL must use HTTP or HTTPS. Both sources use the `max_image_size` limit from `/app/info`. A supported image MIME type is sufficient for URLs without a filename extension. (optional) (default to undefined)
let compress: boolean; //Compress image (optional) (default to undefined)
let hd: boolean; //Send a high-definition image rendition (maximum edge 2560px). Overrides compress when true. (optional) (default to undefined)
let duration: number; //Disappearing message duration in seconds. Allowed values: 0 (no expiry), 86400 (24h), 604800 (7d), 7776000 (90d). (optional) (default to undefined)
let isForwarded: boolean; //Whether this is a forwarded message (optional) (default to undefined)
let allowReshare: boolean; //Show the reshare button to status viewers. Requires `phone` to be `status@broadcast`; GOWA rejects the field for any other recipient. (optional) (default to undefined)

const { status, data } = await apiInstance.sendImage(
    xDeviceId,
    idempotencyKey,
    scheduledAt,
    timezone,
    recurrence,
    weekdays,
    dayOfMonth,
    endAt,
    occurrenceLimit,
    phone,
    caption,
    mentions,
    replyMessageId,
    viewOnce,
    image,
    imageUrl,
    compress,
    hd,
    duration,
    isForwarded,
    allowReshare
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|
| **scheduledAt** | [**string**] | RFC3339 time of the first send. Must be in the future. The first send always happens at this time, even if it falls outside &#x60;weekdays&#x60; or &#x60;day_of_month&#x60;; those set the repeats that follow. | (optional) defaults to undefined|
| **timezone** | [**string**] | IANA timezone used to compute recurring runs. Required when scheduled_at is set. | (optional) defaults to undefined|
| **recurrence** | [**string**]**Array<&#39;once&#39; &#124; &#39;daily&#39; &#124; &#39;weekly&#39; &#124; &#39;monthly&#39;>** | How often to repeat the send | (optional) defaults to 'once'|
| **weekdays** | **Array&lt;number&gt;** | Days to send on, 0&#x3D;Sunday through 6&#x3D;Saturday. Required when recurrence is weekly. | (optional) defaults to undefined|
| **dayOfMonth** | [**number**] | Day of the month to send on, clamped to the month\\\&#39;s last day. Required when recurrence is monthly. | (optional) defaults to undefined|
| **endAt** | [**string**] | Recurring only. No sends happen after this time; must be after scheduled_at. | (optional) defaults to undefined|
| **occurrenceLimit** | [**number**] | Recurring only. Stop after this many sends. | (optional) defaults to undefined|
| **phone** | [**string**] | Phone number with country code | (optional) defaults to undefined|
| **caption** | [**string**] | Caption to send | (optional) defaults to undefined|
| **mentions** | **Array&lt;string&gt;** | List of phone numbers to mention (ghost mentions - no @ required in caption). &#x60;@phone&#x60; in the caption is also mentioned. Use special keyword \\\&quot;@everyone\\\&quot; to mention all group participants. Send one &#x60;mentions&#x60; form field per entry.  | (optional) defaults to undefined|
| **replyMessageId** | [**string**] | Message ID that you want reply | (optional) defaults to undefined|
| **viewOnce** | [**boolean**] | View once | (optional) defaults to undefined|
| **image** | [**File**] | Image to send | (optional) defaults to undefined|
| **imageUrl** | [**string**] | Supply exactly one of &#x60;image&#x60; or &#x60;image_url&#x60;. The URL must use HTTP or HTTPS. Both sources use the &#x60;max_image_size&#x60; limit from &#x60;/app/info&#x60;. A supported image MIME type is sufficient for URLs without a filename extension. | (optional) defaults to undefined|
| **compress** | [**boolean**] | Compress image | (optional) defaults to undefined|
| **hd** | [**boolean**] | Send a high-definition image rendition (maximum edge 2560px). Overrides compress when true. | (optional) defaults to undefined|
| **duration** | [**number**] | Disappearing message duration in seconds. Allowed values: 0 (no expiry), 86400 (24h), 604800 (7d), 7776000 (90d). | (optional) defaults to undefined|
| **isForwarded** | [**boolean**] | Whether this is a forwarded message | (optional) defaults to undefined|
| **allowReshare** | [**boolean**] | Show the reshare button to status viewers. Requires &#x60;phone&#x60; to be &#x60;status@broadcast&#x60;; GOWA rejects the field for any other recipient. | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendInteractive**
> SendResponse sendInteractive(interactiveSendRequest)

Immediate-only REST send for native-flow buttons, selection lists, location requests, and carousels. Not supported by scheduled sends or MCP. Uses an unofficial protocol; API success does not guarantee recipient rendering or delivery. Accepts individual user or group recipients only. Provide either buttons or cards. Overall HTTP body limits also apply. 

### Example

```typescript
import {
    SendApi,
    Configuration,
    InteractiveSendRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let interactiveSendRequest: InteractiveSendRequest; //
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let idempotencyKey: string; //Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)

const { status, data } = await apiInstance.sendInteractive(
    interactiveSendRequest,
    xDeviceId,
    idempotencyKey
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **interactiveSendRequest** | **InteractiveSendRequest**|  | |
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Accepted for send; recipient rendering is unverified |  -  |
|**400** | Invalid recipient, text, button parameters, or image limits |  -  |
|**500** | Device, media upload, or WhatsApp send failure |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendLink**
> SendResponse sendLink()


### Example

```typescript
import {
    SendApi,
    Configuration,
    SendLinkRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let idempotencyKey: string; //Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
let sendLinkRequest: SendLinkRequest; // (optional)

const { status, data } = await apiInstance.sendLink(
    xDeviceId,
    idempotencyKey,
    sendLinkRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendLinkRequest** | **SendLinkRequest**|  | |
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendLocation**
> SendResponse sendLocation()


### Example

```typescript
import {
    SendApi,
    Configuration,
    SendLocationRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let idempotencyKey: string; //Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
let sendLocationRequest: SendLocationRequest; // (optional)

const { status, data } = await apiInstance.sendLocation(
    xDeviceId,
    idempotencyKey,
    sendLocationRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendLocationRequest** | **SendLocationRequest**|  | |
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendMessage**
> SendResponse sendMessage()


### Example

```typescript
import {
    SendApi,
    Configuration,
    SendMessageRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let idempotencyKey: string; //Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
let sendMessageRequest: SendMessageRequest; // (optional)

const { status, data } = await apiInstance.sendMessage(
    xDeviceId,
    idempotencyKey,
    sendMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendMessageRequest** | **SendMessageRequest**|  | |
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendPoll**
> SendResponse sendPoll(sendPollRequest)


### Example

```typescript
import {
    SendApi,
    Configuration,
    SendPollRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let sendPollRequest: SendPollRequest; //
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let idempotencyKey: string; //Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)

const { status, data } = await apiInstance.sendPoll(
    sendPollRequest,
    xDeviceId,
    idempotencyKey
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendPollRequest** | **SendPollRequest**|  | |
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendPresence**
> SendResponse sendPresence(sendPresenceRequest)


### Example

```typescript
import {
    SendApi,
    Configuration,
    SendPresenceRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let sendPresenceRequest: SendPresenceRequest; //
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.sendPresence(
    sendPresenceRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendPresenceRequest** | **SendPresenceRequest**|  | |
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendSticker**
> SendResponse sendSticker()

Send an image as a WebP sticker. Animated GIF uploads and GIF URLs are converted using FFmpeg and webpmux. Single-frame GIFs produce static stickers. GIF input is limited to the configured image byte limit, 300 frames and 40 million cumulative canvas pixels. Animated WebP stickers must be 512×512 pixels, under 500 KiB and at most 10 seconds long.

### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let idempotencyKey: string; //Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
let scheduledAt: string; //RFC3339 time of the first send. Must be in the future. The first send always happens at this time, even if it falls outside `weekdays` or `day_of_month`; those set the repeats that follow. (optional) (default to undefined)
let timezone: string; //IANA timezone used to compute recurring runs. Required when scheduled_at is set. (optional) (default to undefined)
let recurrence: string; //How often to repeat the send (optional) (default to 'once')
let weekdays: Array<number>; //Days to send on, 0=Sunday through 6=Saturday. Required when recurrence is weekly. (optional) (default to undefined)
let dayOfMonth: number; //Day of the month to send on, clamped to the month\\\'s last day. Required when recurrence is monthly. (optional) (default to undefined)
let endAt: string; //Recurring only. No sends happen after this time; must be after scheduled_at. (optional) (default to undefined)
let occurrenceLimit: number; //Recurring only. Stop after this many sends. (optional) (default to undefined)
let phone: string; //Phone number with country code (optional) (default to undefined)
let sticker: File; //Sticker image file (jpg/jpeg/png/webp/gif) (optional) (default to undefined)
let stickerUrl: string; //Supply exactly one of `sticker` or `sticker_url`. The URL must use HTTP or HTTPS. Both sources use the `max_image_size` limit from `/app/info`. A supported image MIME type is sufficient for URLs without a filename extension. (optional) (default to undefined)
let duration: number; //Disappearing message duration in seconds. Allowed values: 0 (no expiry), 86400 (24h), 604800 (7d), 7776000 (90d). (optional) (default to undefined)
let replyMessageId: string; //Message ID that you want reply (optional) (default to undefined)
let isForwarded: boolean; //Whether this is a forwarded sticker (optional) (default to undefined)

const { status, data } = await apiInstance.sendSticker(
    xDeviceId,
    idempotencyKey,
    scheduledAt,
    timezone,
    recurrence,
    weekdays,
    dayOfMonth,
    endAt,
    occurrenceLimit,
    phone,
    sticker,
    stickerUrl,
    duration,
    replyMessageId,
    isForwarded
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|
| **scheduledAt** | [**string**] | RFC3339 time of the first send. Must be in the future. The first send always happens at this time, even if it falls outside &#x60;weekdays&#x60; or &#x60;day_of_month&#x60;; those set the repeats that follow. | (optional) defaults to undefined|
| **timezone** | [**string**] | IANA timezone used to compute recurring runs. Required when scheduled_at is set. | (optional) defaults to undefined|
| **recurrence** | [**string**]**Array<&#39;once&#39; &#124; &#39;daily&#39; &#124; &#39;weekly&#39; &#124; &#39;monthly&#39;>** | How often to repeat the send | (optional) defaults to 'once'|
| **weekdays** | **Array&lt;number&gt;** | Days to send on, 0&#x3D;Sunday through 6&#x3D;Saturday. Required when recurrence is weekly. | (optional) defaults to undefined|
| **dayOfMonth** | [**number**] | Day of the month to send on, clamped to the month\\\&#39;s last day. Required when recurrence is monthly. | (optional) defaults to undefined|
| **endAt** | [**string**] | Recurring only. No sends happen after this time; must be after scheduled_at. | (optional) defaults to undefined|
| **occurrenceLimit** | [**number**] | Recurring only. Stop after this many sends. | (optional) defaults to undefined|
| **phone** | [**string**] | Phone number with country code | (optional) defaults to undefined|
| **sticker** | [**File**] | Sticker image file (jpg/jpeg/png/webp/gif) | (optional) defaults to undefined|
| **stickerUrl** | [**string**] | Supply exactly one of &#x60;sticker&#x60; or &#x60;sticker_url&#x60;. The URL must use HTTP or HTTPS. Both sources use the &#x60;max_image_size&#x60; limit from &#x60;/app/info&#x60;. A supported image MIME type is sufficient for URLs without a filename extension. | (optional) defaults to undefined|
| **duration** | [**number**] | Disappearing message duration in seconds. Allowed values: 0 (no expiry), 86400 (24h), 604800 (7d), 7776000 (90d). | (optional) defaults to undefined|
| **replyMessageId** | [**string**] | Message ID that you want reply | (optional) defaults to undefined|
| **isForwarded** | [**boolean**] | Whether this is a forwarded sticker | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendVideo**
> SendResponse sendVideo()


### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let idempotencyKey: string; //Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
let scheduledAt: string; //RFC3339 time of the first send. Must be in the future. The first send always happens at this time, even if it falls outside `weekdays` or `day_of_month`; those set the repeats that follow. (optional) (default to undefined)
let timezone: string; //IANA timezone used to compute recurring runs. Required when scheduled_at is set. (optional) (default to undefined)
let recurrence: string; //How often to repeat the send (optional) (default to 'once')
let weekdays: Array<number>; //Days to send on, 0=Sunday through 6=Saturday. Required when recurrence is weekly. (optional) (default to undefined)
let dayOfMonth: number; //Day of the month to send on, clamped to the month\\\'s last day. Required when recurrence is monthly. (optional) (default to undefined)
let endAt: string; //Recurring only. No sends happen after this time; must be after scheduled_at. (optional) (default to undefined)
let occurrenceLimit: number; //Recurring only. Stop after this many sends. (optional) (default to undefined)
let phone: string; //Phone number with country code (optional) (default to undefined)
let caption: string; //Caption to send (optional) (default to undefined)
let mentions: Array<string>; //List of phone numbers to mention (ghost mentions - no @ required in caption). `@phone` in the caption is also mentioned. Use special keyword \\\"@everyone\\\" to mention all group participants. Send one `mentions` form field per entry.  (optional) (default to undefined)
let replyMessageId: string; //Message ID that you want reply (optional) (default to undefined)
let viewOnce: boolean; //View once (optional) (default to undefined)
let video: File; //Video to send (optional) (default to undefined)
let videoUrl: string; //Supply exactly one of `video` or `video_url`. The URL must use HTTP or HTTPS. Both sources use the `max_video_size` limit from `/app/info`. (optional) (default to undefined)
let compress: boolean; //Compress video (optional) (default to undefined)
let hd: boolean; //Send an H.264 8-bit YUV 4:2:0 high-definition video rendition at CRF 23, capped at 1280x1280 while preserving aspect ratio and avoiding upscaling. Overrides compress when true. (optional) (default to undefined)
let gifPlayback: boolean; //Display video as GIF (looping, silent, autoplay) (optional) (default to undefined)
let duration: number; //Disappearing message duration in seconds. Allowed values: 0 (no expiry), 86400 (24h), 604800 (7d), 7776000 (90d). (optional) (default to undefined)
let isForwarded: boolean; //Whether this is a forwarded message (optional) (default to undefined)
let allowReshare: boolean; //Show the reshare button to status viewers. Requires `phone` to be `status@broadcast`; GOWA rejects the field for any other recipient. (optional) (default to undefined)

const { status, data } = await apiInstance.sendVideo(
    xDeviceId,
    idempotencyKey,
    scheduledAt,
    timezone,
    recurrence,
    weekdays,
    dayOfMonth,
    endAt,
    occurrenceLimit,
    phone,
    caption,
    mentions,
    replyMessageId,
    viewOnce,
    video,
    videoUrl,
    compress,
    hd,
    gifPlayback,
    duration,
    isForwarded,
    allowReshare
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|
| **scheduledAt** | [**string**] | RFC3339 time of the first send. Must be in the future. The first send always happens at this time, even if it falls outside &#x60;weekdays&#x60; or &#x60;day_of_month&#x60;; those set the repeats that follow. | (optional) defaults to undefined|
| **timezone** | [**string**] | IANA timezone used to compute recurring runs. Required when scheduled_at is set. | (optional) defaults to undefined|
| **recurrence** | [**string**]**Array<&#39;once&#39; &#124; &#39;daily&#39; &#124; &#39;weekly&#39; &#124; &#39;monthly&#39;>** | How often to repeat the send | (optional) defaults to 'once'|
| **weekdays** | **Array&lt;number&gt;** | Days to send on, 0&#x3D;Sunday through 6&#x3D;Saturday. Required when recurrence is weekly. | (optional) defaults to undefined|
| **dayOfMonth** | [**number**] | Day of the month to send on, clamped to the month\\\&#39;s last day. Required when recurrence is monthly. | (optional) defaults to undefined|
| **endAt** | [**string**] | Recurring only. No sends happen after this time; must be after scheduled_at. | (optional) defaults to undefined|
| **occurrenceLimit** | [**number**] | Recurring only. Stop after this many sends. | (optional) defaults to undefined|
| **phone** | [**string**] | Phone number with country code | (optional) defaults to undefined|
| **caption** | [**string**] | Caption to send | (optional) defaults to undefined|
| **mentions** | **Array&lt;string&gt;** | List of phone numbers to mention (ghost mentions - no @ required in caption). &#x60;@phone&#x60; in the caption is also mentioned. Use special keyword \\\&quot;@everyone\\\&quot; to mention all group participants. Send one &#x60;mentions&#x60; form field per entry.  | (optional) defaults to undefined|
| **replyMessageId** | [**string**] | Message ID that you want reply | (optional) defaults to undefined|
| **viewOnce** | [**boolean**] | View once | (optional) defaults to undefined|
| **video** | [**File**] | Video to send | (optional) defaults to undefined|
| **videoUrl** | [**string**] | Supply exactly one of &#x60;video&#x60; or &#x60;video_url&#x60;. The URL must use HTTP or HTTPS. Both sources use the &#x60;max_video_size&#x60; limit from &#x60;/app/info&#x60;. | (optional) defaults to undefined|
| **compress** | [**boolean**] | Compress video | (optional) defaults to undefined|
| **hd** | [**boolean**] | Send an H.264 8-bit YUV 4:2:0 high-definition video rendition at CRF 23, capped at 1280x1280 while preserving aspect ratio and avoiding upscaling. Overrides compress when true. | (optional) defaults to undefined|
| **gifPlayback** | [**boolean**] | Display video as GIF (looping, silent, autoplay) | (optional) defaults to undefined|
| **duration** | [**number**] | Disappearing message duration in seconds. Allowed values: 0 (no expiry), 86400 (24h), 604800 (7d), 7776000 (90d). | (optional) defaults to undefined|
| **isForwarded** | [**boolean**] | Whether this is a forwarded message | (optional) defaults to undefined|
| **allowReshare** | [**boolean**] | Show the reshare button to status viewers. Requires &#x60;phone&#x60; to be &#x60;status@broadcast&#x60;; GOWA rejects the field for any other recipient. | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

