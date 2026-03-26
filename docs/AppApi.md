# AppApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**appDevices**](#appdevices) | **GET** /app/devices | Get list connected devices|
|[**appLogin**](#applogin) | **GET** /app/login | Login to whatsapp server|
|[**appLoginWithCode**](#apploginwithcode) | **GET** /app/login-with-code | Login with pairing code|
|[**appLogout**](#applogout) | **GET** /app/logout | Remove database and logout|
|[**appReconnect**](#appreconnect) | **GET** /app/reconnect | Reconnecting to whatsapp server|
|[**appStatus**](#appstatus) | **GET** /app/status | Get connection status|

# **appDevices**
> DeviceResponse appDevices()

Returns all device IDs known to the server, including placeholders created via the device API. Devices are now persisted in the storage registry so IDs remain stable after application restarts. 

### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new AppApi(configuration);

const { status, data } = await apiInstance.appDevices();
```

### Parameters
This endpoint does not have any parameters.


### Return type

**DeviceResponse**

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

# **appLogin**
> LoginResponse appLogin()


### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new AppApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.appLogin(
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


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
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appLoginWithCode**
> LoginWithCodeResponse appLoginWithCode()


### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new AppApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let phone: string; //Your phone number (optional) (default to undefined)

const { status, data } = await apiInstance.appLoginWithCode(
    xDeviceId,
    phone
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **phone** | [**string**] | Your phone number | (optional) defaults to undefined|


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
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appLogout**
> GenericResponse appLogout()


### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new AppApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.appLogout(
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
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
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appReconnect**
> GenericResponse appReconnect()


### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new AppApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.appReconnect(
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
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
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appStatus**
> AppStatus200Response appStatus()

Check whether the WhatsApp client is connected and logged in

### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new AppApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.appStatus(
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**AppStatus200Response**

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
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

