# AppApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**appDevices**](#appdevices) | **GET** /app/devices | Get list connected devices|
|[**appInfo**](#appinfo) | **GET** /app/info | Get server metadata|
|[**appLogin**](#applogin) | **GET** /app/login | Login to whatsapp server|
|[**appLoginWithCode**](#apploginwithcode) | **GET** /app/login-with-code | Login with pairing code|
|[**appLogout**](#applogout) | **GET** /app/logout | Logout the active device (keeps the device slot)|
|[**appMetrics**](#appmetrics) | **GET** /app/metrics | Get server health metrics|
|[**appPasskeyConfirm**](#apppasskeyconfirm) | **POST** /app/passkey/confirm | Confirm the passkey pairing code|
|[**appPasskeyResponse**](#apppasskeyresponse) | **POST** /app/passkey/response | Submit the WebAuthn assertion for passkey pairing|
|[**appPasskeyStatus**](#apppasskeystatus) | **GET** /app/passkey | Get pending passkey pairing state|
|[**appReconnect**](#appreconnect) | **GET** /app/reconnect | Reconnecting to whatsapp server|
|[**appStatus**](#appstatus) | **GET** /app/status | Get connection status|
|[**health**](#health) | **GET** /health | Health check|

# **appDevices**
> DeviceResponse appDevices()

Returns all device IDs known to the server, including placeholders created via the device API. Devices are now persisted in the storage registry so IDs remain stable after application restarts. 

### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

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

# **appInfo**
> AppInfo200Response appInfo()

Returns server version, base path, media size limits, and enabled features. Requires no device; intended for standalone UIs (gowa-ui) that previously read these values from the embedded dashboard HTML. 

### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new AppApi(configuration);

const { status, data } = await apiInstance.appInfo();
```

### Parameters
This endpoint does not have any parameters.


### Return type

**AppInfo200Response**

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
} from '@aldinokemal2104/gowa-sdk-node';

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
} from '@aldinokemal2104/gowa-sdk-node';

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

Logs the active device out of WhatsApp and clears its session. The device slot (id and display name) is kept, so it stays listed (disconnected) and can be re-paired under the same id. Use DELETE /devices/{device_id} to remove the slot.

### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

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

# **appMetrics**
> AppMetrics200Response appMetrics()

Memory of the process and of its container (cgroup v2, then v1), CPU time, size of statics/media and storages (walk cached for a minute), free space on the volume, the session store and how many devices are registered, logged in and connected. Requires no device. Nullable fields are unknown on the current platform (non-Linux) or unlimited (container memory limit). Folder usage is best effort: missing or unreadable entries are omitted, and symlink targets are not traversed. Container metrics use the standard /sys/fs/cgroup mount and are null when unavailable. Uptime includes process initialization. 

### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new AppApi(configuration);

const { status, data } = await apiInstance.appMetrics();
```

### Parameters
This endpoint does not have any parameters.


### Return type

**AppMetrics200Response**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **appPasskeyConfirm**
> GenericResponse appPasskeyConfirm()

Confirms that the pairing code from the PASSKEY_CONFIRMATION event was shown to the user and matches the code displayed on the phone. Only needed when skip_handoff_ux is false. 

### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new AppApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.appPasskeyConfirm(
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

# **appPasskeyResponse**
> GenericResponse appPasskeyResponse(webAuthnAssertion)

Send the WebAuthn assertion produced for the pending challenge (see GET /app/passkey). The assertion must be produced by an authenticator holding the WhatsApp account\'s passkey, against WhatsApp\'s relying-party ID; the payload format matches PublicKeyCredential.toJSON(). If the assertion is submitted within the 5-minute handoff window, pairing is confirmed automatically; otherwise a confirmation code is issued (PASSKEY_CONFIRMATION websocket event) and must be confirmed via POST /app/passkey/confirm. 

### Example

```typescript
import {
    AppApi,
    Configuration,
    WebAuthnAssertion
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new AppApi(configuration);

let webAuthnAssertion: WebAuthnAssertion; //
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.appPasskeyResponse(
    webAuthnAssertion,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **webAuthnAssertion** | **WebAuthnAssertion**|  | |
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

# **appPasskeyStatus**
> PasskeyStatusResponse appPasskeyStatus()

Passkey pairing is initiated from the phone during QR login. When the phone requests it, the server sends a WebAuthn challenge which is stored here (also broadcast over the websocket as PASSKEY_REQUEST) until a response is submitted. 

### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new AppApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.appPasskeyStatus(
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**PasskeyStatusResponse**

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
} from '@aldinokemal2104/gowa-sdk-node';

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
} from '@aldinokemal2104/gowa-sdk-node';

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

# **health**
> string health()

Public health probe registered at `/health`; it is not prefixed by `APP_BASE_PATH`.

### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new AppApi(configuration);

const { status, data } = await apiInstance.health();
```

### Parameters
This endpoint does not have any parameters.


### Return type

**string**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Service healthy |  -  |
|**503** | Service unavailable |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

