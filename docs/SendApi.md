# SendApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**cancelBlast**](#cancelblast) | **POST** /send/blasts/{id}/cancel | Cancel a Blast|
|[**cancelScheduledSend**](#cancelscheduledsend) | **POST** /send/schedules/{schedule_id}/cancel | Cancel a scheduled send|
|[**createBlast**](#createblast) | **POST** /send/blasts | Create a Blast|
|[**getBlast**](#getblast) | **GET** /send/blasts/{id} | Get a Blast|
|[**getScheduledSend**](#getscheduledsend) | **GET** /send/schedules/{schedule_id} | Get a scheduled send|
|[**listBlastRecipients**](#listblastrecipients) | **GET** /send/blasts/{id}/recipients | List Blast recipients|
|[**listBlasts**](#listblasts) | **GET** /send/blasts | List Blasts|
|[**listScheduledSends**](#listscheduledsends) | **GET** /send/schedules | List scheduled sends|
|[**pauseBlast**](#pauseblast) | **POST** /send/blasts/{id}/pause | Pause a Blast|
|[**pauseScheduledSend**](#pausescheduledsend) | **POST** /send/schedules/{schedule_id}/pause | Pause a scheduled send|
|[**previewBlast**](#previewblast) | **POST** /send/blasts/preview | Preview a Blast|
|[**resumeBlast**](#resumeblast) | **POST** /send/blasts/{id}/resume | Resume a Blast|
|[**resumeScheduledSend**](#resumescheduledsend) | **POST** /send/schedules/{schedule_id}/resume | Resume a paused scheduled send|
|[**sendAudio**](#sendaudio) | **POST** /send/audio | Send Audio|
|[**sendChatPresence**](#sendchatpresence) | **POST** /send/chat-presence | Send chat presence (typing indicator)|
|[**sendContact**](#sendcontact) | **POST** /send/contact | Send Contact|
|[**sendFile**](#sendfile) | **POST** /send/file | Send File|
|[**sendImage**](#sendimage) | **POST** /send/image | Send Image|
|[**sendInteractive**](#sendinteractive) | **POST** /send/interactive | Send an experimental interactive message|
|[**sendInteractiveReply**](#sendinteractivereply) | **POST** /send/interactive-reply | Answer a received list, buttons, template or native-flow message (experimental)|
|[**sendLink**](#sendlink) | **POST** /send/link | Send Link|
|[**sendLocation**](#sendlocation) | **POST** /send/location | Send Location|
|[**sendMessage**](#sendmessage) | **POST** /send/message | Send Message|
|[**sendPoll**](#sendpoll) | **POST** /send/poll | Create a poll|
|[**sendPresence**](#sendpresence) | **POST** /send/presence | Send presence status|
|[**sendSticker**](#sendsticker) | **POST** /send/sticker | Send Sticker|
|[**sendVideo**](#sendvideo) | **POST** /send/video | Send Video|

# **cancelBlast**
> BlastSummaryResponse cancelBlast()

Cancels a queued, running, or paused Blast and marks pending rows cancelled immediately. A row already marked `sending` can still finish, even if its attachment is still uploading. Poll the summary until `sending` reaches zero. 

### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let id: string; //ID returned in the Blast summary. (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.cancelBlast(
    id,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **id** | [**string**] | ID returned in the Blast summary. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**BlastSummaryResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, text/plain


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Updated Blast summary |  -  |
|**400** | DEVICE_ID_REQUIRED when GOWA cannot select a single slot. INVALID_IDEMPOTENCY_KEY for an invalid header. VALIDATION_ERROR for invalid input or an unavailable action.  |  -  |
|**401** | Basic Auth credentials are missing or invalid, or the Device API key is invalid (INVALID_DEVICE_API_KEY). |  -  |
|**403** | The browser origin is not allowed (CROSS_SITE_REQUEST_BLOCKED), or the device or scopes are forbidden (ACCESS_DENIED). |  -  |
|**404** | DEVICE_NOT_FOUND for an unknown device slot. NOT_FOUND when the selected slot has no Blast with this ID.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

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
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.cancelScheduledSend(
    scheduleId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **scheduleId** | [**string**] | Schedule ID returned as &#x60;schedule_id&#x60; by a scheduled send | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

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

# **createBlast**
> BlastSummaryResponse createBlast()

Queue a one-time Blast to private WhatsApp recipients who have consented to receive the message. The server revalidates the entire request and rejects it if any row is invalid or if there are no valid recipients. Sends start when due and the original account is online. The original CSV file is discarded after processing. Pass the `sender_ref` returned by a full preview to require the same sending account. Without it, direct REST creation uses the account paired at submission time. 

### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let recipientsCsv: File; // (default to undefined)
let name: string; // (default to undefined)
let messageType: string; // (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once with 1 to 255 printable ASCII characters. Empty or repeated headers return 400 INVALID_IDEMPOTENCY_KEY. Retrying the same request with the same key, account and slot returns the stored Blast even after a restart, cancellation or the scheduled time. Deleting the slot clears this record and invalidates old Blast IDs and sender references even if you reuse the alias. An unpaired slot returns 409 DEVICE_NOT_READY. Reusing the key in that slot with different content or a different paired account returns 409 IDEMPOTENCY_KEY_REUSED.  (optional) (default to undefined)
let senderRef: string; //Optional sender check. Copy `results.sender_ref` from the full preview unchanged. (optional) (default to undefined)
let template: string; // (optional) (default to undefined)
let intervalSeconds: number; // (optional) (default to 2)
let scheduledAt: string; //Future RFC 3339 start time through year 9999 UTC. Omit to queue for sending now. (optional) (default to undefined)
let timezone: string; // (optional) (default to undefined)
let image: File; // (optional) (default to undefined)
let video: File; // (optional) (default to undefined)
let file: File; // (optional) (default to undefined)

const { status, data } = await apiInstance.createBlast(
    recipientsCsv,
    name,
    messageType,
    xDeviceId,
    idempotencyKey,
    senderRef,
    template,
    intervalSeconds,
    scheduledAt,
    timezone,
    image,
    video,
    file
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **recipientsCsv** | [**File**] |  | defaults to undefined|
| **name** | [**string**] |  | defaults to undefined|
| **messageType** | [**string**]**Array<&#39;text&#39; &#124; &#39;image&#39; &#124; &#39;video&#39; &#124; &#39;file&#39;>** |  | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once with 1 to 255 printable ASCII characters. Empty or repeated headers return 400 INVALID_IDEMPOTENCY_KEY. Retrying the same request with the same key, account and slot returns the stored Blast even after a restart, cancellation or the scheduled time. Deleting the slot clears this record and invalidates old Blast IDs and sender references even if you reuse the alias. An unpaired slot returns 409 DEVICE_NOT_READY. Reusing the key in that slot with different content or a different paired account returns 409 IDEMPOTENCY_KEY_REUSED.  | (optional) defaults to undefined|
| **senderRef** | [**string**] | Optional sender check. Copy &#x60;results.sender_ref&#x60; from the full preview unchanged. | (optional) defaults to undefined|
| **template** | [**string**] |  | (optional) defaults to undefined|
| **intervalSeconds** | [**number**] |  | (optional) defaults to 2|
| **scheduledAt** | [**string**] | Future RFC 3339 start time through year 9999 UTC. Omit to queue for sending now. | (optional) defaults to undefined|
| **timezone** | [**string**] |  | (optional) defaults to undefined|
| **image** | [**File**] |  | (optional) defaults to undefined|
| **video** | [**File**] |  | (optional) defaults to undefined|
| **file** | [**File**] |  | (optional) defaults to undefined|


### Return type

**BlastSummaryResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json, text/plain


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Blast queued, or the existing Blast returned for an identical replay |  -  |
|**400** | DEVICE_ID_REQUIRED when GOWA cannot select a single slot. INVALID_IDEMPOTENCY_KEY for an invalid header. VALIDATION_ERROR for invalid input or an unavailable action.  |  -  |
|**401** | Basic Auth credentials are missing or invalid, or the Device API key is invalid (INVALID_DEVICE_API_KEY). |  -  |
|**403** | The browser origin is not allowed (CROSS_SITE_REQUEST_BLOCKED), or the device or scopes are forbidden (ACCESS_DENIED). |  -  |
|**404** | DEVICE_NOT_FOUND for an unknown slot. NOT_FOUND if the slot changes during submission without a &#x60;sender_ref&#x60; precondition.  |  -  |
|**409** | DEVICE_NOT_READY if the slot is unpaired or the supplied &#x60;sender_ref&#x60; no longer matches. IDEMPOTENCY_KEY_REUSED if a stored Blast in this slot uses the key for another account or different content.  |  -  |
|**413** | The entire multipart body exceeds &#x60;max_video_size&#x60; in bytes. |  -  |
|**500** | Storage or media processing failure, including missing FFmpeg. |  -  |
|**504** | The request deadline expired (GATEWAY_TIMEOUT). Retry an identical submission with the same key. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getBlast**
> BlastSummaryResponse getBlast()


### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let id: string; //ID returned in the Blast summary. (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.getBlast(
    id,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **id** | [**string**] | ID returned in the Blast summary. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**BlastSummaryResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, text/plain


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Blast summary including counts by recipient status |  -  |
|**400** | DEVICE_ID_REQUIRED when GOWA cannot select a single slot. INVALID_IDEMPOTENCY_KEY for an invalid header. VALIDATION_ERROR for invalid input or an unavailable action.  |  -  |
|**401** | Basic Auth credentials are missing or invalid, or the Device API key is invalid (INVALID_DEVICE_API_KEY). |  -  |
|**404** | DEVICE_NOT_FOUND for an unknown device slot. NOT_FOUND when the selected slot has no Blast with this ID.  |  -  |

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
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.getScheduledSend(
    scheduleId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **scheduleId** | [**string**] | Schedule ID returned as &#x60;schedule_id&#x60; by a scheduled send | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**ScheduleResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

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

# **listBlastRecipients**
> BlastRecipientListResponse listBlastRecipients()


### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let id: string; //ID returned in the Blast summary. (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let status: BlastRecipientStatus; //Filter by recipient status. (optional) (default to undefined)
let limit: number; //Maximum number of matching items to return. (optional) (default to 25)
let offset: number; //Number of matching items to skip. (optional) (default to 0)

const { status, data } = await apiInstance.listBlastRecipients(
    id,
    xDeviceId,
    status,
    limit,
    offset
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **id** | [**string**] | ID returned in the Blast summary. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **status** | **BlastRecipientStatus** | Filter by recipient status. | (optional) defaults to undefined|
| **limit** | [**number**] | Maximum number of matching items to return. | (optional) defaults to 25|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|


### Return type

**BlastRecipientListResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, text/plain


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Page of recipient messages and outcomes |  -  |
|**400** | DEVICE_ID_REQUIRED when GOWA cannot select a single slot. INVALID_IDEMPOTENCY_KEY for an invalid header. VALIDATION_ERROR for invalid input or an unavailable action.  |  -  |
|**401** | Basic Auth credentials are missing or invalid, or the Device API key is invalid (INVALID_DEVICE_API_KEY). |  -  |
|**404** | DEVICE_NOT_FOUND for an unknown device slot. NOT_FOUND when the selected slot has no Blast with this ID.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listBlasts**
> BlastListResponse listBlasts()

Lists Blasts for the selected device slot.

### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let status: BlastStatus; //Filter by Blast status. (optional) (default to undefined)
let limit: number; //Maximum number of matching items to return. (optional) (default to 25)
let offset: number; //Number of matching items to skip. (optional) (default to 0)

const { status, data } = await apiInstance.listBlasts(
    xDeviceId,
    status,
    limit,
    offset
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **status** | **BlastStatus** | Filter by Blast status. | (optional) defaults to undefined|
| **limit** | [**number**] | Maximum number of matching items to return. | (optional) defaults to 25|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|


### Return type

**BlastListResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, text/plain


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Page of Blasts |  -  |
|**400** | DEVICE_ID_REQUIRED when GOWA cannot select a single slot. INVALID_IDEMPOTENCY_KEY for an invalid header. VALIDATION_ERROR for invalid input or an unavailable action.  |  -  |
|**401** | Basic Auth credentials are missing or invalid, or the Device API key is invalid (INVALID_DEVICE_API_KEY). |  -  |
|**404** | The requested device slot does not exist (DEVICE_NOT_FOUND). |  -  |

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

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **status** | [**&#39;active&#39; | &#39;running&#39; | &#39;paused&#39; | &#39;completed&#39; | &#39;failed&#39; | &#39;cancelled&#39;**]**Array<&#39;active&#39; &#124; &#39;running&#39; &#124; &#39;paused&#39; &#124; &#39;completed&#39; &#124; &#39;failed&#39; &#124; &#39;cancelled&#39;>** | Only schedules in this status | (optional) defaults to undefined|
| **search** | [**string**] | Match the recipient or the message text | (optional) defaults to undefined|
| **messageType** | [**&#39;text&#39; | &#39;image&#39; | &#39;file&#39; | &#39;video&#39; | &#39;audio&#39; | &#39;sticker&#39; | &#39;contact&#39; | &#39;link&#39; | &#39;location&#39; | &#39;poll&#39; | &#39;forward&#39;**]**Array<&#39;text&#39; &#124; &#39;image&#39; &#124; &#39;file&#39; &#124; &#39;video&#39; &#124; &#39;audio&#39; &#124; &#39;sticker&#39; &#124; &#39;contact&#39; &#124; &#39;link&#39; &#124; &#39;location&#39; &#124; &#39;poll&#39; &#124; &#39;forward&#39;>** | Only this kind of scheduled send | (optional) defaults to undefined|
| **limit** | [**number**] | Maximum number of matching items to return. | (optional) defaults to 25|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|


### Return type

**ScheduleListResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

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

# **pauseBlast**
> BlastSummaryResponse pauseBlast()

Pauses a queued or running Blast. A send already in flight can finish. Once due, a paused Blast at the head of the queue blocks the next due Blast in the same slot until it is resumed or cancelled. 

### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let id: string; //ID returned in the Blast summary. (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.pauseBlast(
    id,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **id** | [**string**] | ID returned in the Blast summary. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**BlastSummaryResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, text/plain


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Updated Blast summary |  -  |
|**400** | DEVICE_ID_REQUIRED when GOWA cannot select a single slot. INVALID_IDEMPOTENCY_KEY for an invalid header. VALIDATION_ERROR for invalid input or an unavailable action.  |  -  |
|**401** | Basic Auth credentials are missing or invalid, or the Device API key is invalid (INVALID_DEVICE_API_KEY). |  -  |
|**403** | The browser origin is not allowed (CROSS_SITE_REQUEST_BLOCKED), or the device or scopes are forbidden (ACCESS_DENIED). |  -  |
|**404** | DEVICE_NOT_FOUND for an unknown device slot. NOT_FOUND when the selected slot has no Blast with this ID.  |  -  |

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
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.pauseScheduledSend(
    scheduleId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **scheduleId** | [**string**] | Schedule ID returned as &#x60;schedule_id&#x60; by a scheduled send | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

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

# **previewBlast**
> BlastPreviewResponse previewBlast()

Check the CSV and discover template variables, or validate the full Blast request before creating it. Send only `recipients_csv` for the initial check. This mode uses the default interval and returns an empty `previews` array. A full preview renders the first three valid rows at most and validates every row, including rows outside the preview. Preview checks the number format without contacting WhatsApp or storing the upload. Before confirming consent, compare the full preview\'s `sender_ref` with the selected device\'s value from `GET /devices?include_sender_ref=true` or `GET /devices/{device_id}`. If either is missing or they differ, refresh the device and preview again. GOWA checks that it can decode images or extract a video frame. 

### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let recipientsCsv: File; //Comma-delimited UTF-8 CSV, up to 10 MiB. A UTF-8 BOM and quoted multiline fields are accepted. A `phone` header is required. Use international private numbers with 4 to 15 digits, a nonzero first digit and an optional leading plus. Duplicate digit strings are invalid. Limits are 100,000 recipient rows, 256 columns, and 256 KiB per record.  (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let name: string; //Blast name. Required for a full preview and for creation. (optional) (default to undefined)
let messageType: string; //Required for a full preview and for creation. (optional) (default to undefined)
let template: string; //Required for text, optional caption for media. Refer to CSV headers using `{{name}}` or `{{phone}}`. Substitution runs once for each recipient. The template and each rendered message are limited to 64 KiB. The total rendered content is limited to 32 MiB.  (optional) (default to undefined)
let intervalSeconds: number; //Minimum seconds before the next attempt (default 2), measured from the end of the previous attempt, including failures. That attempt\\\'s interval applies even if the next Blast uses a different interval. The sending account shares this timing across Blasts and sibling slots.  (optional) (default to undefined)
let scheduledAt: string; //Future RFC 3339 start time through year 9999 UTC. Omit to queue for sending now. (optional) (default to undefined)
let timezone: string; //IANA timezone required when scheduling a Blast. (optional) (default to undefined)
let image: File; //One shared upload, required for image Blasts. (optional) (default to undefined)
let video: File; //One shared upload, required for video Blasts. (optional) (default to undefined)
let file: File; //One shared upload, required for file Blasts. (optional) (default to undefined)

const { status, data } = await apiInstance.previewBlast(
    recipientsCsv,
    xDeviceId,
    name,
    messageType,
    template,
    intervalSeconds,
    scheduledAt,
    timezone,
    image,
    video,
    file
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **recipientsCsv** | [**File**] | Comma-delimited UTF-8 CSV, up to 10 MiB. A UTF-8 BOM and quoted multiline fields are accepted. A &#x60;phone&#x60; header is required. Use international private numbers with 4 to 15 digits, a nonzero first digit and an optional leading plus. Duplicate digit strings are invalid. Limits are 100,000 recipient rows, 256 columns, and 256 KiB per record.  | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **name** | [**string**] | Blast name. Required for a full preview and for creation. | (optional) defaults to undefined|
| **messageType** | [**string**]**Array<&#39;text&#39; &#124; &#39;image&#39; &#124; &#39;video&#39; &#124; &#39;file&#39;>** | Required for a full preview and for creation. | (optional) defaults to undefined|
| **template** | [**string**] | Required for text, optional caption for media. Refer to CSV headers using &#x60;{{name}}&#x60; or &#x60;{{phone}}&#x60;. Substitution runs once for each recipient. The template and each rendered message are limited to 64 KiB. The total rendered content is limited to 32 MiB.  | (optional) defaults to undefined|
| **intervalSeconds** | [**number**] | Minimum seconds before the next attempt (default 2), measured from the end of the previous attempt, including failures. That attempt\\\&#39;s interval applies even if the next Blast uses a different interval. The sending account shares this timing across Blasts and sibling slots.  | (optional) defaults to undefined|
| **scheduledAt** | [**string**] | Future RFC 3339 start time through year 9999 UTC. Omit to queue for sending now. | (optional) defaults to undefined|
| **timezone** | [**string**] | IANA timezone required when scheduling a Blast. | (optional) defaults to undefined|
| **image** | [**File**] | One shared upload, required for image Blasts. | (optional) defaults to undefined|
| **video** | [**File**] | One shared upload, required for video Blasts. | (optional) defaults to undefined|
| **file** | [**File**] | One shared upload, required for file Blasts. | (optional) defaults to undefined|


### Return type

**BlastPreviewResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json, text/plain


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Counts, variables, up to three rendered messages, and up to twenty row errors |  -  |
|**400** | DEVICE_ID_REQUIRED when GOWA cannot select a single slot. INVALID_IDEMPOTENCY_KEY for an invalid header. VALIDATION_ERROR for invalid input or an unavailable action.  |  -  |
|**401** | Basic Auth credentials are missing or invalid, or the Device API key is invalid (INVALID_DEVICE_API_KEY). |  -  |
|**403** | The browser origin is not allowed (CROSS_SITE_REQUEST_BLOCKED), or the device or scopes are forbidden (ACCESS_DENIED). |  -  |
|**404** | The requested device slot does not exist (DEVICE_NOT_FOUND). |  -  |
|**413** | The entire multipart body exceeds &#x60;max_video_size&#x60; in bytes. |  -  |
|**500** | Storage or media processing failure, including missing FFmpeg. |  -  |
|**504** | The request deadline expired (GATEWAY_TIMEOUT). Retry an identical submission with the same key. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **resumeBlast**
> BlastSummaryResponse resumeBlast()

Resumes a paused Blast for the original sending account.

### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let id: string; //ID returned in the Blast summary. (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.resumeBlast(
    id,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **id** | [**string**] | ID returned in the Blast summary. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**BlastSummaryResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json, text/plain


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Updated Blast summary |  -  |
|**400** | DEVICE_ID_REQUIRED when GOWA cannot select a single slot. INVALID_IDEMPOTENCY_KEY for an invalid header. VALIDATION_ERROR for invalid input or an unavailable action.  |  -  |
|**401** | Basic Auth credentials are missing or invalid, or the Device API key is invalid (INVALID_DEVICE_API_KEY). |  -  |
|**403** | The browser origin is not allowed (CROSS_SITE_REQUEST_BLOCKED), or the device or scopes are forbidden (ACCESS_DENIED). |  -  |
|**404** | DEVICE_NOT_FOUND for an unknown device slot. NOT_FOUND when the selected slot has no Blast with this ID.  |  -  |
|**409** | The original account is no longer paired in this slot (DEVICE_NOT_READY) |  -  |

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
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.resumeScheduledSend(
    scheduleId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **scheduleId** | [**string**] | Schedule ID returned as &#x60;schedule_id&#x60; by a scheduled send | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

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

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|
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

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | DEVICE_NOT_READY if the selected device is disconnected or not paired. IDEMPOTENCY_KEY_REUSED if the key was already used for a different recipient.  |  -  |
|**429** | The message was not sent. SEND_PACING_LIMITED: opt-in send pacing (&#x60;WHATSAPP_SEND_PACING_ENABLED&#x60;) refused it before it reached WhatsApp. The account reached its per-minute, daily send or new conversation limit, or WhatsApp refused several sends in a row. Retry after &#x60;results.retry_after&#x60; seconds. WA_REACHOUT_TIMELOCK: WhatsApp itself refused the send with error 463, and no retry time is known.  |  * Retry-After - Seconds until the send is admitted. Sent with SEND_PACING_LIMITED only. <br>  |
|**500** | Internal Server Error |  -  |
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendChatPresence**
> SendResponse sendChatPresence(sendChatPresenceRequest)

Show that you are typing (`start`) or recording audio (`recording`), or clear either indicator (`stop`). Presence cannot be scheduled; a request with `scheduled_at` is rejected with 400.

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
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.sendChatPresence(
    sendChatPresenceRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendChatPresenceRequest** | **SendChatPresenceRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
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

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | DEVICE_NOT_READY if the selected device is disconnected or not paired. IDEMPOTENCY_KEY_REUSED if the key was already used for a different recipient.  |  -  |
|**429** | The message was not sent. SEND_PACING_LIMITED: opt-in send pacing (&#x60;WHATSAPP_SEND_PACING_ENABLED&#x60;) refused it before it reached WhatsApp. The account reached its per-minute, daily send or new conversation limit, or WhatsApp refused several sends in a row. Retry after &#x60;results.retry_after&#x60; seconds. WA_REACHOUT_TIMELOCK: WhatsApp itself refused the send with error 463, and no retry time is known.  |  * Retry-After - Seconds until the send is admitted. Sent with SEND_PACING_LIMITED only. <br>  |
|**500** | Internal Server Error |  -  |
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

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

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|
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

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | DEVICE_NOT_READY if the selected device is disconnected or not paired. IDEMPOTENCY_KEY_REUSED if the key was already used for a different recipient.  |  -  |
|**429** | The message was not sent. SEND_PACING_LIMITED: opt-in send pacing (&#x60;WHATSAPP_SEND_PACING_ENABLED&#x60;) refused it before it reached WhatsApp. The account reached its per-minute, daily send or new conversation limit, or WhatsApp refused several sends in a row. Retry after &#x60;results.retry_after&#x60; seconds. WA_REACHOUT_TIMELOCK: WhatsApp itself refused the send with error 463, and no retry time is known.  |  * Retry-After - Seconds until the send is admitted. Sent with SEND_PACING_LIMITED only. <br>  |
|**500** | Internal Server Error |  -  |
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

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

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|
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

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | DEVICE_NOT_READY if the selected device is disconnected or not paired. IDEMPOTENCY_KEY_REUSED if the key was already used for a different recipient.  |  -  |
|**429** | The message was not sent. SEND_PACING_LIMITED: opt-in send pacing (&#x60;WHATSAPP_SEND_PACING_ENABLED&#x60;) refused it before it reached WhatsApp. The account reached its per-minute, daily send or new conversation limit, or WhatsApp refused several sends in a row. Retry after &#x60;results.retry_after&#x60; seconds. WA_REACHOUT_TIMELOCK: WhatsApp itself refused the send with error 463, and no retry time is known.  |  * Retry-After - Seconds until the send is admitted. Sent with SEND_PACING_LIMITED only. <br>  |
|**500** | Internal Server Error |  -  |
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendInteractive**
> SendResponse sendInteractive(interactiveSendRequest)

Send native-flow buttons, selection lists, location requests or carousels immediately over REST or with the MCP tool `whatsapp_send` and `type: \"interactive\"`. Scheduling is unsupported. This unofficial protocol does not guarantee delivery or rendering. Choose an individual or group recipient and supply either buttons or cards. The HTTP body size limit still applies. 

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
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)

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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Accepted for send; recipient rendering is unverified |  -  |
|**400** | Invalid recipient, text, button parameters, or image limits |  -  |
|**409** | DEVICE_NOT_READY if the selected device is disconnected or not paired. IDEMPOTENCY_KEY_REUSED if the key was already used for a different recipient.  |  -  |
|**429** | The message was not sent. SEND_PACING_LIMITED: opt-in send pacing (&#x60;WHATSAPP_SEND_PACING_ENABLED&#x60;) refused it before it reached WhatsApp. The account reached its per-minute, daily send or new conversation limit, or WhatsApp refused several sends in a row. Retry after &#x60;results.retry_after&#x60; seconds. WA_REACHOUT_TIMELOCK: WhatsApp itself refused the send with error 463, and no retry time is known.  |  * Retry-After - Seconds until the send is admitted. Sent with SEND_PACING_LIMITED only. <br>  |
|**500** | Media upload or WhatsApp send failure |  -  |
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendInteractiveReply**
> SendResponse sendInteractiveReply(sendInteractiveReplyRequest)

Submit a selection to a WhatsApp bot. This experimental REST endpoint sends immediately. Scheduling and MCP are unsupported. A successful response confirms submission only. The bot may ignore the choice.  The original message must be stored for the sending device in the recipient\'s chat. The reply quotes its stored text and inherits the chat\'s disappearing-message timer. Retry with the same Idempotency-Key to retrieve a completed send even if the original menu has since been deleted.  For quick replies, use the webhook button’s reply_kind as kind. Use list for a row, buttons for a reply button, template for a template button or native_flow for a version 3 native-flow response. For quick_reply and single_select, a nonempty string in params_json.id takes precedence over selected_id. The final params_json object must fit within 8192 UTF-8 bytes.  The contributor verified list replies against a live bot. The buttons, template and native_flow replies have only been tested with local message fixtures. 

### Example

```typescript
import {
    SendApi,
    Configuration,
    SendInteractiveReplyRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let sendInteractiveReplyRequest: SendInteractiveReplyRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)

const { status, data } = await apiInstance.sendInteractiveReply(
    sendInteractiveReplyRequest,
    xDeviceId,
    idempotencyKey
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendInteractiveReplyRequest** | **SendInteractiveReplyRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | WhatsApp accepted the submission |  -  |
|**400** | Invalid request or the quoted message is missing from this device or chat |  -  |
|**409** | DEVICE_NOT_READY if the selected device is disconnected or not paired. IDEMPOTENCY_KEY_REUSED if the key was already used for a different recipient.  |  -  |
|**429** | The message was not sent. SEND_PACING_LIMITED: opt-in send pacing (&#x60;WHATSAPP_SEND_PACING_ENABLED&#x60;) refused it before it reached WhatsApp. The account reached its per-minute, daily send or new conversation limit, or WhatsApp refused several sends in a row. Retry after &#x60;results.retry_after&#x60; seconds. WA_REACHOUT_TIMELOCK: WhatsApp itself refused the send with error 463, and no retry time is known.  |  * Retry-After - Seconds until the send is admitted. Sent with SEND_PACING_LIMITED only. <br>  |
|**500** | Chat storage or WhatsApp send failure |  -  |
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendLink**
> SendResponse sendLink()

Supply phone, link and caption. GOWA fetches page metadata when all three preview fields are empty or omitted. Any nonempty preview field skips page lookup and uses only the supplied preview values.

### Example

```typescript
import {
    SendApi,
    Configuration,
    SendLinkRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | DEVICE_NOT_READY if the selected device is disconnected or not paired. IDEMPOTENCY_KEY_REUSED if the key was already used for a different recipient.  |  -  |
|**429** | The message was not sent. SEND_PACING_LIMITED: opt-in send pacing (&#x60;WHATSAPP_SEND_PACING_ENABLED&#x60;) refused it before it reached WhatsApp. The account reached its per-minute, daily send or new conversation limit, or WhatsApp refused several sends in a row. Retry after &#x60;results.retry_after&#x60; seconds. WA_REACHOUT_TIMELOCK: WhatsApp itself refused the send with error 463, and no retry time is known.  |  * Retry-After - Seconds until the send is admitted. Sent with SEND_PACING_LIMITED only. <br>  |
|**500** | Internal Server Error |  -  |
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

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

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | DEVICE_NOT_READY if the selected device is disconnected or not paired. IDEMPOTENCY_KEY_REUSED if the key was already used for a different recipient.  |  -  |
|**429** | The message was not sent. SEND_PACING_LIMITED: opt-in send pacing (&#x60;WHATSAPP_SEND_PACING_ENABLED&#x60;) refused it before it reached WhatsApp. The account reached its per-minute, daily send or new conversation limit, or WhatsApp refused several sends in a row. Retry after &#x60;results.retry_after&#x60; seconds. WA_REACHOUT_TIMELOCK: WhatsApp itself refused the send with error 463, and no retry time is known.  |  * Retry-After - Seconds until the send is admitted. Sent with SEND_PACING_LIMITED only. <br>  |
|**500** | Internal Server Error |  -  |
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendMessage**
> SendResponse sendMessage()

Send text to a phone or chat. Only text sent to status@broadcast accepts background_color, text_color and font.

### Example

```typescript
import {
    SendApi,
    Configuration,
    SendMessageRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | DEVICE_NOT_READY if the selected device is disconnected or not paired. IDEMPOTENCY_KEY_REUSED if the key was already used for a different recipient.  |  -  |
|**429** | The message was not sent. SEND_PACING_LIMITED: opt-in send pacing (&#x60;WHATSAPP_SEND_PACING_ENABLED&#x60;) refused it before it reached WhatsApp. The account reached its per-minute, daily send or new conversation limit, or WhatsApp refused several sends in a row. Retry after &#x60;results.retry_after&#x60; seconds. WA_REACHOUT_TIMELOCK: WhatsApp itself refused the send with error 463, and no retry time is known.  |  * Retry-After - Seconds until the send is admitted. Sent with SEND_PACING_LIMITED only. <br>  |
|**500** | Internal Server Error |  -  |
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **sendPoll**
> SendResponse sendPoll(sendPollRequest)

Create a new poll. To vote on an existing poll or withdraw a vote, use POST /message/{message_id}/poll-vote with the original poll ID.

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
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)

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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | DEVICE_NOT_READY if the selected device is disconnected or not paired. IDEMPOTENCY_KEY_REUSED if the key was already used for a different recipient.  |  -  |
|**429** | The message was not sent. SEND_PACING_LIMITED: opt-in send pacing (&#x60;WHATSAPP_SEND_PACING_ENABLED&#x60;) refused it before it reached WhatsApp. The account reached its per-minute, daily send or new conversation limit, or WhatsApp refused several sends in a row. Retry after &#x60;results.retry_after&#x60; seconds. WA_REACHOUT_TIMELOCK: WhatsApp itself refused the send with error 463, and no retry time is known.  |  * Retry-After - Seconds until the send is admitted. Sent with SEND_PACING_LIMITED only. <br>  |
|**500** | Internal Server Error |  -  |
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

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
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.sendPresence(
    sendPresenceRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendPresenceRequest** | **SendPresenceRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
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

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|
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

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | DEVICE_NOT_READY if the selected device is disconnected or not paired. IDEMPOTENCY_KEY_REUSED if the key was already used for a different recipient.  |  -  |
|**429** | The message was not sent. SEND_PACING_LIMITED: opt-in send pacing (&#x60;WHATSAPP_SEND_PACING_ENABLED&#x60;) refused it before it reached WhatsApp. The account reached its per-minute, daily send or new conversation limit, or WhatsApp refused several sends in a row. Retry after &#x60;results.retry_after&#x60; seconds. WA_REACHOUT_TIMELOCK: WhatsApp itself refused the send with error 463, and no retry time is known.  |  * Retry-After - Seconds until the send is admitted. Sent with SEND_PACING_LIMITED only. <br>  |
|**500** | Internal Server Error |  -  |
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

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

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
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
let asNote: boolean; //Send as a round video note. Cannot be combined with `caption`, `view_once` or `gif_playback`, or sent to a channel or `status@broadcast`. Check `video_note` in `/app/info` first; older servers ignore this field and send a regular video. (optional) (default to undefined)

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
    allowReshare,
    asNote
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|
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
| **asNote** | [**boolean**] | Send as a round video note. Cannot be combined with &#x60;caption&#x60;, &#x60;view_once&#x60; or &#x60;gif_playback&#x60;, or sent to a channel or &#x60;status@broadcast&#x60;. Check &#x60;video_note&#x60; in &#x60;/app/info&#x60; first; older servers ignore this field and send a regular video. | (optional) defaults to undefined|


### Return type

**SendResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | DEVICE_NOT_READY if the selected device is disconnected or not paired. IDEMPOTENCY_KEY_REUSED if the key was already used for a different recipient.  |  -  |
|**429** | The message was not sent. SEND_PACING_LIMITED: opt-in send pacing (&#x60;WHATSAPP_SEND_PACING_ENABLED&#x60;) refused it before it reached WhatsApp. The account reached its per-minute, daily send or new conversation limit, or WhatsApp refused several sends in a row. Retry after &#x60;results.retry_after&#x60; seconds. WA_REACHOUT_TIMELOCK: WhatsApp itself refused the send with error 463, and no retry time is known.  |  * Retry-After - Seconds until the send is admitted. Sent with SEND_PACING_LIMITED only. <br>  |
|**500** | Internal Server Error |  -  |
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

