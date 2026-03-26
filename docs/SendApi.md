# SendApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**sendAudio**](#sendaudio) | **POST** /send/audio | Send Audio|
|[**sendChatPresence**](#sendchatpresence) | **POST** /send/chat-presence | Send chat presence (typing indicator)|
|[**sendContact**](#sendcontact) | **POST** /send/contact | Send Contact|
|[**sendFile**](#sendfile) | **POST** /send/file | Send File|
|[**sendImage**](#sendimage) | **POST** /send/image | Send Image|
|[**sendLink**](#sendlink) | **POST** /send/link | Send Link|
|[**sendLocation**](#sendlocation) | **POST** /send/location | Send Location|
|[**sendMessage**](#sendmessage) | **POST** /send/message | Send Message|
|[**sendPoll**](#sendpoll) | **POST** /send/poll | Send Poll / Vote|
|[**sendPresence**](#sendpresence) | **POST** /send/presence | Send presence status|
|[**sendSticker**](#sendsticker) | **POST** /send/sticker | Send Sticker|
|[**sendVideo**](#sendvideo) | **POST** /send/video | Send Video|

# **sendAudio**
> SendResponse sendAudio()


### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let phone: string; //Phone number with country code (optional) (default to undefined)
let audio: File; //Audio to send (optional) (default to undefined)
let audioUrl: string; //Audio URL to send (optional) (default to undefined)
let isForwarded: boolean; //Whether this is a forwarded message (optional) (default to undefined)
let duration: number; //Disappearing message duration in seconds (optional) (optional) (default to undefined)

const { status, data } = await apiInstance.sendAudio(
    xDeviceId,
    phone,
    audio,
    audioUrl,
    isForwarded,
    duration
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **phone** | [**string**] | Phone number with country code | (optional) defaults to undefined|
| **audio** | [**File**] | Audio to send | (optional) defaults to undefined|
| **audioUrl** | [**string**] | Audio URL to send | (optional) defaults to undefined|
| **isForwarded** | [**boolean**] | Whether this is a forwarded message | (optional) defaults to undefined|
| **duration** | [**number**] | Disappearing message duration in seconds (optional) | (optional) defaults to undefined|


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

Send typing indicator to start or stop showing that you are composing a message

### Example

```typescript
import {
    SendApi,
    Configuration,
    SendChatPresenceRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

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
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let sendContactRequest: SendContactRequest; // (optional)

const { status, data } = await apiInstance.sendContact(
    xDeviceId,
    sendContactRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendContactRequest** | **SendContactRequest**|  | |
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

# **sendFile**
> SendResponse sendFile()


### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let phone: string; //Phone number with country code (optional) (default to undefined)
let caption: string; //Caption to send (optional) (default to undefined)
let file: File; //File to send (optional) (default to undefined)
let isForwarded: boolean; //Whether this is a forwarded message (optional) (default to undefined)
let duration: number; //Disappearing message duration in seconds (optional) (optional) (default to undefined)

const { status, data } = await apiInstance.sendFile(
    xDeviceId,
    phone,
    caption,
    file,
    isForwarded,
    duration
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **phone** | [**string**] | Phone number with country code | (optional) defaults to undefined|
| **caption** | [**string**] | Caption to send | (optional) defaults to undefined|
| **file** | [**File**] | File to send | (optional) defaults to undefined|
| **isForwarded** | [**boolean**] | Whether this is a forwarded message | (optional) defaults to undefined|
| **duration** | [**number**] | Disappearing message duration in seconds (optional) | (optional) defaults to undefined|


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
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let phone: string; //Phone number with country code (optional) (default to undefined)
let caption: string; //Caption to send (optional) (default to undefined)
let viewOnce: boolean; //View once (optional) (default to undefined)
let image: File; //Image to send (optional) (default to undefined)
let imageUrl: string; //Image URL to send (optional) (default to undefined)
let compress: boolean; //Compress image (optional) (default to undefined)
let duration: number; //Disappearing message duration in seconds (optional) (optional) (default to undefined)
let isForwarded: boolean; //Whether this is a forwarded message (optional) (default to undefined)

const { status, data } = await apiInstance.sendImage(
    xDeviceId,
    phone,
    caption,
    viewOnce,
    image,
    imageUrl,
    compress,
    duration,
    isForwarded
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **phone** | [**string**] | Phone number with country code | (optional) defaults to undefined|
| **caption** | [**string**] | Caption to send | (optional) defaults to undefined|
| **viewOnce** | [**boolean**] | View once | (optional) defaults to undefined|
| **image** | [**File**] | Image to send | (optional) defaults to undefined|
| **imageUrl** | [**string**] | Image URL to send | (optional) defaults to undefined|
| **compress** | [**boolean**] | Compress image | (optional) defaults to undefined|
| **duration** | [**number**] | Disappearing message duration in seconds (optional) | (optional) defaults to undefined|
| **isForwarded** | [**boolean**] | Whether this is a forwarded message | (optional) defaults to undefined|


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

# **sendLink**
> SendResponse sendLink()


### Example

```typescript
import {
    SendApi,
    Configuration,
    SendLinkRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let sendLinkRequest: SendLinkRequest; // (optional)

const { status, data } = await apiInstance.sendLink(
    xDeviceId,
    sendLinkRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendLinkRequest** | **SendLinkRequest**|  | |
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

# **sendLocation**
> SendResponse sendLocation()


### Example

```typescript
import {
    SendApi,
    Configuration,
    SendLocationRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let sendLocationRequest: SendLocationRequest; // (optional)

const { status, data } = await apiInstance.sendLocation(
    xDeviceId,
    sendLocationRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendLocationRequest** | **SendLocationRequest**|  | |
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

# **sendMessage**
> SendResponse sendMessage()


### Example

```typescript
import {
    SendApi,
    Configuration,
    SendMessageRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let sendMessageRequest: SendMessageRequest; // (optional)

const { status, data } = await apiInstance.sendMessage(
    xDeviceId,
    sendMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendMessageRequest** | **SendMessageRequest**|  | |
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

# **sendPoll**
> SendResponse sendPoll(sendPollRequest)


### Example

```typescript
import {
    SendApi,
    Configuration,
    SendPollRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let sendPollRequest: SendPollRequest; //
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.sendPoll(
    sendPollRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **sendPollRequest** | **SendPollRequest**|  | |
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

# **sendPresence**
> SendResponse sendPresence(sendPresenceRequest)


### Example

```typescript
import {
    SendApi,
    Configuration,
    SendPresenceRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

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

Send sticker with automatic conversion to WebP format

### Example

```typescript
import {
    SendApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let phone: string; //Phone number with country code (optional) (default to undefined)
let sticker: File; //Sticker image file (jpg/jpeg/png/webp/gif) (optional) (default to undefined)
let stickerUrl: string; //URL of sticker image to send (optional) (default to undefined)
let duration: number; //Disappearing message duration in seconds (optional) (optional) (default to undefined)
let isForwarded: boolean; //Whether this is a forwarded sticker (optional) (default to undefined)

const { status, data } = await apiInstance.sendSticker(
    xDeviceId,
    phone,
    sticker,
    stickerUrl,
    duration,
    isForwarded
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **phone** | [**string**] | Phone number with country code | (optional) defaults to undefined|
| **sticker** | [**File**] | Sticker image file (jpg/jpeg/png/webp/gif) | (optional) defaults to undefined|
| **stickerUrl** | [**string**] | URL of sticker image to send | (optional) defaults to undefined|
| **duration** | [**number**] | Disappearing message duration in seconds (optional) | (optional) defaults to undefined|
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
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new SendApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let phone: string; //Phone number with country code (optional) (default to undefined)
let caption: string; //Caption to send (optional) (default to undefined)
let viewOnce: boolean; //View once (optional) (default to undefined)
let video: File; //Video to send (optional) (default to undefined)
let videoUrl: string; //Video URL to send (optional) (default to undefined)
let compress: boolean; //Compress video (optional) (default to undefined)
let duration: number; //Disappearing message duration in seconds (optional) (optional) (default to undefined)
let isForwarded: boolean; //Whether this is a forwarded message (optional) (default to undefined)

const { status, data } = await apiInstance.sendVideo(
    xDeviceId,
    phone,
    caption,
    viewOnce,
    video,
    videoUrl,
    compress,
    duration,
    isForwarded
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **phone** | [**string**] | Phone number with country code | (optional) defaults to undefined|
| **caption** | [**string**] | Caption to send | (optional) defaults to undefined|
| **viewOnce** | [**boolean**] | View once | (optional) defaults to undefined|
| **video** | [**File**] | Video to send | (optional) defaults to undefined|
| **videoUrl** | [**string**] | Video URL to send | (optional) defaults to undefined|
| **compress** | [**boolean**] | Compress video | (optional) defaults to undefined|
| **duration** | [**number**] | Disappearing message duration in seconds (optional) | (optional) defaults to undefined|
| **isForwarded** | [**boolean**] | Whether this is a forwarded message | (optional) defaults to undefined|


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

