# CallApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**listCallLogs**](#listcalllogs) | **GET** /call/logs | Get list of call logs|
|[**rejectCall**](#rejectcall) | **POST** /call/reject | Reject an incoming call|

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

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let limit: number; //Maximum number of call logs to return (optional) (default to 25)
let offset: number; //Number of call logs to skip (for pagination) (optional) (default to 0)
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
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **limit** | [**number**] | Maximum number of call logs to return | (optional) defaults to 25|
| **offset** | [**number**] | Number of call logs to skip (for pagination) | (optional) defaults to 0|
| **chatJid** | [**string**] | Only return calls belonging to this chat JID | (optional) defaults to undefined|


### Return type

**CallLogListResponse**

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
|**401** | Unauthorized |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rejectCall**
> GenericResponse rejectCall(rejectCallRequest)

Programmatically reject a specific incoming call. This endpoint allows selective call rejection based on your application logic (e.g., time-of-day rules, caller whitelists, agent availability).  The call must still be ringing — rejection will fail if the call has already ended or been answered.  This is complementary to the auto-reject feature (`WHATSAPP_AUTO_REJECT_CALL=true`) which rejects all incoming calls globally. Use this API for fine-grained control.  **Required fields from webhook:** - `caller_jid`: Use `payload.from` from the `call.offer` webhook event - `call_id`: Use `payload.call_id` from the `call.offer` webhook event 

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
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.rejectCall(
    rejectCallRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **rejectCallRequest** | **RejectCallRequest**|  | |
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
|**200** | Call rejected successfully |  -  |
|**400** | Bad Request (missing or invalid fields) |  -  |
|**500** | Internal Server Error (call already ended, not connected, etc.) |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

