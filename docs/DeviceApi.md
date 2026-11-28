# DeviceApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**addDevice**](#adddevice) | **POST** /devices | Add a new device|
|[**getDevice**](#getdevice) | **GET** /devices/{device_id} | Get device info|
|[**getDeviceStatus**](#getdevicestatus) | **GET** /devices/{device_id}/status | Get device connection status|
|[**getDeviceWebhook**](#getdevicewebhook) | **GET** /devices/{device_id}/webhook | Get device webhook configuration|
|[**listDevices**](#listdevices) | **GET** /devices | List all devices|
|[**loginDevice**](#logindevice) | **GET** /devices/{device_id}/login | Login a device with QR code|
|[**loginDeviceWithCode**](#logindevicewithcode) | **POST** /devices/{device_id}/login/code | Login a device with pairing code|
|[**logoutDevice**](#logoutdevice) | **POST** /devices/{device_id}/logout | Logout device|
|[**reconnectDevice**](#reconnectdevice) | **POST** /devices/{device_id}/reconnect | Reconnect device|
|[**removeDevice**](#removedevice) | **DELETE** /devices/{device_id} | Remove a device|
|[**updateDeviceWebhook**](#updatedevicewebhook) | **PATCH** /devices/{device_id}/webhook | Set device webhook configuration|

# **addDevice**
> DeviceAddResponse addDevice()

Create a new device slot for multi-device management

### Example

```typescript
import {
    DeviceApi,
    Configuration,
    AddDeviceRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let addDeviceRequest: AddDeviceRequest; // (optional)

const { status, data } = await apiInstance.addDevice(
    addDeviceRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **addDeviceRequest** | **AddDeviceRequest**|  | |


### Return type

**DeviceAddResponse**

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

# **getDevice**
> DeviceInfoResponse getDevice()

Get detailed information about a specific device

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)

const { status, data } = await apiInstance.getDevice(
    deviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Device ID | defaults to undefined|


### Return type

**DeviceInfoResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**404** | Device not found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getDeviceStatus**
> DeviceStatusResponse getDeviceStatus()

Get the current connection status of a specific device

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)

const { status, data } = await apiInstance.getDeviceStatus(
    deviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Device ID | defaults to undefined|


### Return type

**DeviceStatusResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**404** | Device not found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getDeviceWebhook**
> GetDeviceWebhook200Response getDeviceWebhook()

Get the webhook configuration for a specific device. Returns empty values if no device-specific webhook is set.

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)

const { status, data } = await apiInstance.getDeviceWebhook(
    deviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Device ID | defaults to undefined|


### Return type

**GetDeviceWebhook200Response**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**404** | Device not found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listDevices**
> DeviceListResponse listDevices()

Returns all registered devices with their connection status

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

const { status, data } = await apiInstance.listDevices();
```

### Parameters
This endpoint does not have any parameters.


### Return type

**DeviceListResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **loginDevice**
> DeviceLoginResponse loginDevice()

Start QR pairing for a specific device slot and return a link to the QR image to scan. Equivalent to `GET /app/login` with `X-Device-Id: <device_id>`, with the device taken from the path instead.

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)

const { status, data } = await apiInstance.loginDevice(
    deviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Device ID | defaults to undefined|


### Return type

**DeviceLoginResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**404** | Device not found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **loginDeviceWithCode**
> DeviceLoginWithCodeResponse loginDeviceWithCode()

Start pairing-code login for a specific device slot and return the code to enter on the phone. Equivalent to `GET /app/login-with-code` with `X-Device-Id: <device_id>`, with the device taken from the path instead.

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)
let phone: string; //Phone number to pair with (default to undefined)

const { status, data } = await apiInstance.loginDeviceWithCode(
    deviceId,
    phone
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Device ID | defaults to undefined|
| **phone** | [**string**] | Phone number to pair with | defaults to undefined|


### Return type

**DeviceLoginWithCodeResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**404** | Device not found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **logoutDevice**
> GenericResponse logoutDevice()

Logs a specific device out of WhatsApp and clears its session, but keeps the device slot (id and display name) so it can be re-paired under the same id. To remove the slot entirely, use DELETE /devices/{device_id}.

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)

const { status, data } = await apiInstance.logoutDevice(
    deviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Device ID | defaults to undefined|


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
|**404** | Device not found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **reconnectDevice**
> GenericResponse reconnectDevice()

Reconnect a specific device to WhatsApp

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)

const { status, data } = await apiInstance.reconnectDevice(
    deviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Device ID | defaults to undefined|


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
|**404** | Device not found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **removeDevice**
> GenericResponse removeDevice()

Remove a device slot from the server. This also logs it out of WhatsApp and clears its session and chat data. To log out while keeping the slot, use the logout endpoint instead.

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)

const { status, data } = await apiInstance.removeDevice(
    deviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Device ID | defaults to undefined|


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
|**404** | Device not found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateDeviceWebhook**
> UpdateDeviceWebhook200Response updateDeviceWebhook(updateDeviceWebhookRequest)

Set a custom webhook configuration for a specific device. When set, webhook events for this device will be sent to this URL instead of the global webhook URL. Device-level `webhook_secret`, `webhook_events`, and `webhook_insecure_skip_verify` override the global webhook settings for this device.  Set to empty string to clear and use the global webhook. 

### Example

```typescript
import {
    DeviceApi,
    Configuration,
    UpdateDeviceWebhookRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)
let updateDeviceWebhookRequest: UpdateDeviceWebhookRequest; //

const { status, data } = await apiInstance.updateDeviceWebhook(
    deviceId,
    updateDeviceWebhookRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **updateDeviceWebhookRequest** | **UpdateDeviceWebhookRequest**|  | |
| **deviceId** | [**string**] | Device ID | defaults to undefined|


### Return type

**UpdateDeviceWebhook200Response**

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
|**404** | Device not found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

