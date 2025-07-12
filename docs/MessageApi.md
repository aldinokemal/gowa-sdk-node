# MessageApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**deleteMessage**](#deletemessage) | **POST** /message/{message_id}/delete | Delete Message|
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
let revokeMessageRequest: RevokeMessageRequest; // (optional)

const { status, data } = await apiInstance.deleteMessage(
    messageId,
    revokeMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **revokeMessageRequest** | **RevokeMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|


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
let reactMessageRequest: ReactMessageRequest; // (optional)

const { status, data } = await apiInstance.reactMessage(
    messageId,
    reactMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **reactMessageRequest** | **ReactMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|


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
let readMessageRequest: ReadMessageRequest; // (optional)

const { status, data } = await apiInstance.readMessage(
    messageId,
    readMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **readMessageRequest** | **ReadMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|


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
let revokeMessageRequest: RevokeMessageRequest; // (optional)

const { status, data } = await apiInstance.revokeMessage(
    messageId,
    revokeMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **revokeMessageRequest** | **RevokeMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|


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
let readMessageRequest: ReadMessageRequest; // (optional)

const { status, data } = await apiInstance.starMessage(
    messageId,
    readMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **readMessageRequest** | **ReadMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|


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
let readMessageRequest: ReadMessageRequest; // (optional)

const { status, data } = await apiInstance.unstarMessage(
    messageId,
    readMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **readMessageRequest** | **ReadMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|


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
let updateMessageRequest: UpdateMessageRequest; // (optional)

const { status, data } = await apiInstance.updateMessage(
    messageId,
    updateMessageRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **updateMessageRequest** | **UpdateMessageRequest**|  | |
| **messageId** | [**string**] | Message ID | defaults to undefined|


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

