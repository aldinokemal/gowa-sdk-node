# ChatwootApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**chatwootSyncHistory**](#chatwootsynchistory) | **POST** /chatwoot/sync | Sync message history to Chatwoot|
|[**chatwootSyncStatus**](#chatwootsyncstatus) | **GET** /chatwoot/sync/status | Get Chatwoot sync progress|
|[**chatwootWebhook**](#chatwootwebhook) | **POST** /chatwoot/webhook | Chatwoot webhook endpoint|

# **chatwootSyncHistory**
> ChatwootSyncResponse chatwootSyncHistory()

Initiates a background sync of WhatsApp message history to Chatwoot. Messages from the configured number of days will be imported. This endpoint requires CHATWOOT_ENABLED=true in configuration. 

### Example

```typescript
import {
    ChatwootApi,
    Configuration,
    ChatwootSyncHistoryRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new ChatwootApi(configuration);

let chatwootSyncHistoryRequest: ChatwootSyncHistoryRequest; // (optional)

const { status, data } = await apiInstance.chatwootSyncHistory(
    chatwootSyncHistoryRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **chatwootSyncHistoryRequest** | **ChatwootSyncHistoryRequest**|  | |


### Return type

**ChatwootSyncResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Sync initiated successfully |  -  |
|**400** | Bad Request (device not found or Chatwoot not configured) |  -  |
|**409** | Sync already in progress |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **chatwootSyncStatus**
> ChatwootSyncStatusResponse chatwootSyncStatus()

Returns the current sync progress for a device

### Example

```typescript
import {
    ChatwootApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new ChatwootApi(configuration);

let deviceId: string; //Device ID to check sync status for (optional) (default to undefined)

const { status, data } = await apiInstance.chatwootSyncStatus(
    deviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Device ID to check sync status for | (optional) defaults to undefined|


### Return type

**ChatwootSyncStatusResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Sync status retrieved |  -  |
|**400** | Bad Request |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **chatwootWebhook**
> chatwootWebhook()

Receives webhook events from Chatwoot and sends messages to WhatsApp. Configure this URL in your Chatwoot inbox webhook settings. 

### Example

```typescript
import {
    ChatwootApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new ChatwootApi(configuration);

let body: object; // (optional)

const { status, data } = await apiInstance.chatwootWebhook(
    body
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **body** | **object**|  | |


### Return type

void (empty response body)

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Webhook processed |  -  |
|**503** | Device not available |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

