# MessageApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**deleteMessage**](#deletemessage) | **POST** /message/{message_id}/delete | Delete Message|
|[**downloadMessageMedia**](#downloadmessagemedia) | **GET** /message/{message_id}/download | Download media from message|
|[**reactMessage**](#reactmessage) | **POST** /message/{message_id}/reaction | Send reaction to message|
|[**readMessage**](#readmessage) | **POST** /message/{message_id}/read | Mark as read message|
|[**revokeMessage**](#revokemessage) | **POST** /message/{message_id}/revoke | Revoke Message|
|[**starMessage**](#starmessage) | **POST** /message/{message_id}/star | Star message|
|[**unstarMessage**](#unstarmessage) | **POST** /message/{message_id}/unstar | Unstar message|
|[**updateMessage**](#updatemessage) | **POST** /message/{message_id}/update | Edit message by message ID before 15 minutes|

# **deleteMessage**
> SendResponse deleteMessage()


### Example

```typescript
import {
    MessageApi,
    Configuration,
    RevokeMessageRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new MessageApi(configuration);

let messageId: string; //Message ID (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let revokeMessageRequest: RevokeMessageRequest; // (optional)

const { status, data } = await apiInstance.deleteMessage(
    messageId,
    xDeviceId,
    revokeMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **revokeMessageRequest** | **RevokeMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|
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

# **downloadMessageMedia**
> DownloadMessageMedia200Response downloadMessageMedia()

Download media content (image, video, audio, document) from a message

### Example

```typescript
import {
    MessageApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new MessageApi(configuration);

let messageId: string; //Message ID (default to undefined)
let phone: string; //Phone number with country code (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.downloadMessageMedia(
    messageId,
    phone,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **messageId** | [**string**] | Message ID | defaults to undefined|
| **phone** | [**string**] | Phone number with country code | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**DownloadMessageMedia200Response**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**404** | Message or media not found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reactMessage**
> SendResponse reactMessage()


### Example

```typescript
import {
    MessageApi,
    Configuration,
    ReactMessageRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new MessageApi(configuration);

let messageId: string; //Message ID (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let reactMessageRequest: ReactMessageRequest; // (optional)

const { status, data } = await apiInstance.reactMessage(
    messageId,
    xDeviceId,
    reactMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **reactMessageRequest** | **ReactMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|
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

# **readMessage**
> SendResponse readMessage()


### Example

```typescript
import {
    MessageApi,
    Configuration,
    ReadMessageRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new MessageApi(configuration);

let messageId: string; //Message ID (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let readMessageRequest: ReadMessageRequest; // (optional)

const { status, data } = await apiInstance.readMessage(
    messageId,
    xDeviceId,
    readMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **readMessageRequest** | **ReadMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|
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

# **revokeMessage**
> SendResponse revokeMessage()


### Example

```typescript
import {
    MessageApi,
    Configuration,
    RevokeMessageRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new MessageApi(configuration);

let messageId: string; //Message ID (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let revokeMessageRequest: RevokeMessageRequest; // (optional)

const { status, data } = await apiInstance.revokeMessage(
    messageId,
    xDeviceId,
    revokeMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **revokeMessageRequest** | **RevokeMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|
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

# **starMessage**
> GenericResponse starMessage()


### Example

```typescript
import {
    MessageApi,
    Configuration,
    ReadMessageRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new MessageApi(configuration);

let messageId: string; //Message ID (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let readMessageRequest: ReadMessageRequest; // (optional)

const { status, data } = await apiInstance.starMessage(
    messageId,
    xDeviceId,
    readMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **readMessageRequest** | **ReadMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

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

# **unstarMessage**
> GenericResponse unstarMessage()


### Example

```typescript
import {
    MessageApi,
    Configuration,
    ReadMessageRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new MessageApi(configuration);

let messageId: string; //Message ID (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let readMessageRequest: ReadMessageRequest; // (optional)

const { status, data } = await apiInstance.unstarMessage(
    messageId,
    xDeviceId,
    readMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **readMessageRequest** | **ReadMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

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

# **updateMessage**
> SendResponse updateMessage()


### Example

```typescript
import {
    MessageApi,
    Configuration,
    UpdateMessageRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new MessageApi(configuration);

let messageId: string; //Message ID (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let updateMessageRequest: UpdateMessageRequest; // (optional)

const { status, data } = await apiInstance.updateMessage(
    messageId,
    xDeviceId,
    updateMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **updateMessageRequest** | **UpdateMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|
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

