# DeviceApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**addDevice**](#adddevice) | **POST** /devices | Add a new device|
|[**getDevice**](#getdevice) | **GET** /devices/{device_id} | Get device info|
|[**getDeviceStatus**](#getdevicestatus) | **GET** /devices/{device_id}/status | Get device connection status|
|[**listDevices**](#listdevices) | **GET** /devices | List all devices|
|[**loginDevice**](#logindevice) | **GET** /devices/{device_id}/login | Login device with QR code|
|[**loginDeviceWithCode**](#logindevicewithcode) | **POST** /devices/{device_id}/login/code | Login device with pairing code|
|[**logoutDevice**](#logoutdevice) | **POST** /devices/{device_id}/logout | Logout device|
|[**reconnectDevice**](#reconnectdevice) | **POST** /devices/{device_id}/reconnect | Reconnect device|
|[**removeDevice**](#removedevice) | **DELETE** /devices/{device_id} | Remove a device|

# **addDevice**
> DeviceAddResponse addDevice()

Create a new device slot for multi-device management

### Example

```typescript
import {
    DeviceApi,
    Configuration,
    AddDeviceRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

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
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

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
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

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

# **listDevices**
> DeviceListResponse listDevices()

Returns all registered devices with their connection status

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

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
> LoginResponse loginDevice()

Initiate QR code login for a specific device

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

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

**LoginResponse**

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
> LoginWithCodeResponse loginDeviceWithCode()

Initiate pairing code login for a specific device

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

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

**LoginWithCodeResponse**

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

Logout a specific device from WhatsApp and remove its session

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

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
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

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

Remove a device from the server (does not logout from WhatsApp)

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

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

