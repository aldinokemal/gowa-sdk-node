# DeviceApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**addDevice**](#adddevice) | **POST** /devices | Add a new device|
|[**checkDeviceProxy**](#checkdeviceproxy) | **POST** /devices/{device_id}/proxy/check | Check device proxy|
|[**devicePasskeyConfirm**](#devicepasskeyconfirm) | **POST** /devices/{device_id}/passkey/confirm | Confirm the passkey pairing code|
|[**devicePasskeyResponse**](#devicepasskeyresponse) | **POST** /devices/{device_id}/passkey/response | Submit the WebAuthn assertion for passkey pairing|
|[**devicePasskeyStatus**](#devicepasskeystatus) | **GET** /devices/{device_id}/passkey | Get pending passkey pairing state|
|[**generateDeviceApiKey**](#generatedeviceapikey) | **POST** /devices/{device_id}/api-key | Generate the first API key for a registered device|
|[**getDevice**](#getdevice) | **GET** /devices/{device_id} | Get device info|
|[**getDeviceProxy**](#getdeviceproxy) | **GET** /devices/{device_id}/proxy | Get device proxy|
|[**getDeviceStatus**](#getdevicestatus) | **GET** /devices/{device_id}/status | Get device connection status|
|[**getDeviceWebhook**](#getdevicewebhook) | **GET** /devices/{device_id}/webhook | Get device webhook configuration|
|[**listDevices**](#listdevices) | **GET** /devices | List registered devices|
|[**loginDevice**](#logindevice) | **GET** /devices/{device_id}/login | Login a device with QR code|
|[**loginDeviceWithCode**](#logindevicewithcode) | **POST** /devices/{device_id}/login/code | Login a device with pairing code|
|[**logoutDevice**](#logoutdevice) | **POST** /devices/{device_id}/logout | Logout device|
|[**openDeviceWebSocket**](#opendevicewebsocket) | **GET** /ws | Subscribe to one device\&#39;s events over WebSocket|
|[**reconnectDevice**](#reconnectdevice) | **POST** /devices/{device_id}/reconnect | Reconnect device|
|[**removeDevice**](#removedevice) | **DELETE** /devices/{device_id} | Remove a device|
|[**revokeDeviceApiKey**](#revokedeviceapikey) | **DELETE** /devices/{device_id}/api-key | Revoke the device\&#39;s API key and restore Basic Auth|
|[**rotateDeviceApiKey**](#rotatedeviceapikey) | **POST** /devices/{device_id}/api-key/rotate | Replace an active Device API key|
|[**setDeviceProxy**](#setdeviceproxy) | **PUT** /devices/{device_id}/proxy | Set device proxy|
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
|**409** | The device ID is already registered (DEVICE_ALREADY_EXISTS). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **checkDeviceProxy**
> CheckDeviceProxy200Response checkDeviceProxy()

Open an HTTPS request to WhatsApp Web through `proxy_url`, or through the device\'s current proxy when the body is empty, and report whether it answered and how long it took. The result is `200` either way; read `reachable`. 

### Example

```typescript
import {
    DeviceApi,
    Configuration,
    CheckDeviceProxyRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)
let checkDeviceProxyRequest: CheckDeviceProxyRequest; // (optional)

const { status, data } = await apiInstance.checkDeviceProxy(
    deviceId,
    checkDeviceProxyRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **checkDeviceProxyRequest** | **CheckDeviceProxyRequest**|  | |
| **deviceId** | [**string**] | Device ID | defaults to undefined|


### Return type

**CheckDeviceProxy200Response**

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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **devicePasskeyConfirm**
> GenericResponse devicePasskeyConfirm()

Confirms that the pairing code from the PASSKEY_CONFIRMATION event was shown to the user and matches the code displayed on the phone. Only needed when skip_handoff_ux is false. 

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)

const { status, data } = await apiInstance.devicePasskeyConfirm(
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

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**409** | No passkey confirmation is pending, or the device is disconnected (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **devicePasskeyResponse**
> GenericResponse devicePasskeyResponse(webAuthnAssertion)

Send the WebAuthn assertion produced for the pending challenge (see GET /devices/{device_id}/passkey). The assertion must be produced by an authenticator holding the WhatsApp account\'s passkey, against WhatsApp\'s relying-party ID; the payload format matches PublicKeyCredential.toJSON(). If the assertion is submitted within the 5-minute handoff window, pairing is confirmed automatically; otherwise a confirmation code is issued (PASSKEY_CONFIRMATION websocket event) and must be confirmed via POST /devices/{device_id}/passkey/confirm. 

### Example

```typescript
import {
    DeviceApi,
    Configuration,
    WebAuthnAssertion
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)
let webAuthnAssertion: WebAuthnAssertion; //

const { status, data } = await apiInstance.devicePasskeyResponse(
    deviceId,
    webAuthnAssertion
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **webAuthnAssertion** | **WebAuthnAssertion**|  | |
| **deviceId** | [**string**] | Device ID | defaults to undefined|


### Return type

**GenericResponse**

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
|**409** | No passkey request is pending, or the device is disconnected (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **devicePasskeyStatus**
> PasskeyStatusResponse devicePasskeyStatus()

Passkey pairing is initiated from the phone during QR login. When the phone requests it, the server sends a WebAuthn challenge which is stored here (also broadcast over the websocket as PASSKEY_REQUEST) until a response is submitted. 

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)

const { status, data } = await apiInstance.devicePasskeyStatus(
    deviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Device ID | defaults to undefined|


### Return type

**PasskeyStatusResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **generateDeviceApiKey**
> GenerateDeviceApiKey200Response generateDeviceApiKey(deviceApiKeyRequest)

Requires a nonempty username and password for every APP_BASIC_AUTH account and APP_STATICS_REQUIRE_AUTH=true. One key can be active per device. GOWA stores the key hash and scopes in the application database. Generation disconnects existing WebSockets for this slot and requires signed /statics URLs across the server. Logout keeps the key. Deleting the slot removes it. 

### Example

```typescript
import {
    DeviceApi,
    Configuration,
    DeviceApiKeyRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Exact registered device ID. (default to undefined)
let deviceApiKeyRequest: DeviceApiKeyRequest; //

const { status, data } = await apiInstance.generateDeviceApiKey(
    deviceId,
    deviceApiKeyRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceApiKeyRequest** | **DeviceApiKeyRequest**|  | |
| **deviceId** | [**string**] | Exact registered device ID. | defaults to undefined|


### Return type

**GenerateDeviceApiKey200Response**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Save results.api_key securely. This is the only response containing the secret. |  -  |
|**400** | INVALID_DEVICE_API_SCOPES for malformed input or empty, duplicate or unsupported scopes. |  -  |
|**401** | Missing or invalid administrator credentials. |  -  |
|**403** | DEVICE_API_NOT_CONFIGURED if required settings are missing, ACCESS_DENIED for a Device API credential, or CROSS_SITE_REQUEST_BLOCKED for an untrusted browser origin. |  -  |
|**404** | The device slot does not exist (DEVICE_NOT_FOUND). |  -  |
|**409** | DEVICE_API_KEY_CONFLICT if a key already exists on generation, no key exists on rotation or revocation, or the device or key changed concurrently. |  -  |
|**503** | Device authorization storage is unavailable (DEVICE_API_UNAVAILABLE). |  -  |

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

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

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

# **getDeviceProxy**
> GetDeviceProxy200Response getDeviceProxy()

The device\'s own proxy and the proxy its connection uses. Credentials are masked.

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)

const { status, data } = await apiInstance.getDeviceProxy(
    deviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Device ID | defaults to undefined|


### Return type

**GetDeviceProxy200Response**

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

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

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
> DeviceWebhookResponse getDeviceWebhook()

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

**DeviceWebhookResponse**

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

Returns registered slots and their connection state, including slots that have never been paired. This management route requires no device selector. Slots are ordered by creation time, oldest first, then by device ID. The default list omits `sender_ref` for compatibility with older clients. Request `GET /devices?include_sender_ref=true` to include it for paired slots, or use `GET /devices/{device_id}` to check one sender. 

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let limit: number; //Maximum number of matching items to return. Omit it or send 0 to return every item from `offset` onwards. (optional) (default to 0)
let offset: number; //Number of matching items to skip. (optional) (default to 0)
let includeApiKeyScopes: boolean; //Set to true to include `api_key_scopes` for slots with an active key. Other device responses omit this field. (optional) (default to undefined)

const { status, data } = await apiInstance.listDevices(
    limit,
    offset,
    includeApiKeyScopes
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **limit** | [**number**] | Maximum number of matching items to return. Omit it or send 0 to return every item from &#x60;offset&#x60; onwards. | (optional) defaults to 0|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|
| **includeApiKeyScopes** | [**boolean**] | Set to true to include &#x60;api_key_scopes&#x60; for slots with an active key. Other device responses omit this field. | (optional) defaults to undefined|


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
|**400** | Invalid pagination parameters |  -  |
|**500** | Internal Server Error |  -  |
|**503** | Device authorization storage is unavailable (DEVICE_API_UNAVAILABLE). |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **loginDevice**
> DeviceLoginResponse loginDevice()

Start QR pairing for a specific device slot and return a link to the QR image to scan. While any Device API key is active, fetch the signed qr_link using the same Authorization header. Treat it as a pairing credential.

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

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**404** | Device not found |  -  |
|**409** | The server could not connect to WhatsApp to start pairing (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **loginDeviceWithCode**
> DeviceLoginWithCodeResponse loginDeviceWithCode(loginDeviceWithCodeRequest)

Start pairing-code login for a specific device slot and return the code to enter on the phone.

### Example

```typescript
import {
    DeviceApi,
    Configuration,
    LoginDeviceWithCodeRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)
let loginDeviceWithCodeRequest: LoginDeviceWithCodeRequest; //

const { status, data } = await apiInstance.loginDeviceWithCode(
    deviceId,
    loginDeviceWithCodeRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **loginDeviceWithCodeRequest** | **LoginDeviceWithCodeRequest**|  | |
| **deviceId** | [**string**] | Device ID | defaults to undefined|


### Return type

**DeviceLoginWithCodeResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Invalid phone number or request body |  -  |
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

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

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

# **openDeviceWebSocket**
> openDeviceWebSocket()

Use a WebSocket client for this upgrade. A Device API key selects its own slot. With Basic Auth, include the exact device_id to receive events. FETCH_DEVICES replies only to the requester with the selected slot. For Device API keys, device.qr and passkey notifications also require whatsapp:session. GOWA omits payload.raw even with events=*. 

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Exact slot ID for Basic Auth. A Device API key also accepts a JID resolving to its own slot. (optional) (default to undefined)
let events: string; //Comma-separated webhook event names or * for all permitted WEBHOOK_EVENT frames. (optional) (default to undefined)

const { status, data } = await apiInstance.openDeviceWebSocket(
    deviceId,
    events
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Exact slot ID for Basic Auth. A Device API key also accepts a JID resolving to its own slot. | (optional) defaults to undefined|
| **events** | [**string**] | Comma-separated webhook event names or * for all permitted WEBHOOK_EVENT frames. | (optional) defaults to undefined|


### Return type

void (empty response body)

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**101** | WebSocket upgraded. |  -  |
|**400** | Missing or mismatched device selection. |  -  |
|**401** | Missing or invalid credentials. |  -  |
|**403** | Browser origin, device or scopes are not allowed. |  -  |
|**426** | A WebSocket upgrade is required. |  -  |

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

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**404** | Device not found |  -  |
|**409** | The device has no paired session to reconnect (DEVICE_NOT_READY). Pair it first. |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **removeDevice**
> GenericResponse removeDevice()

Remove a device slot from the server. This also logs it out of WhatsApp and clears its session and the chat data of the account it is paired with. A device that was logged out first can keep that account\'s chat data. To log out while keeping the slot, use the logout endpoint instead.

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

# **revokeDeviceApiKey**
> RevokeDeviceApiKey200Response revokeDeviceApiKey()

Disconnects existing WebSockets for this device. Basic Auth and applicable MCP OAuth grants regain access immediately. To keep the device protected when replacing a leaked key, rotate it instead. 

### Example

```typescript
import {
    DeviceApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Exact registered device ID. (default to undefined)

const { status, data } = await apiInstance.revokeDeviceApiKey(
    deviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Exact registered device ID. | defaults to undefined|


### Return type

**RevokeDeviceApiKey200Response**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Key revoked. |  -  |
|**401** | Missing or invalid administrator credentials. |  -  |
|**403** | DEVICE_API_NOT_CONFIGURED if required settings are missing, ACCESS_DENIED for a Device API credential, or CROSS_SITE_REQUEST_BLOCKED for an untrusted browser origin. |  -  |
|**404** | The device slot does not exist (DEVICE_NOT_FOUND). |  -  |
|**409** | DEVICE_API_KEY_CONFLICT if a key already exists on generation, no key exists on rotation or revocation, or the device or key changed concurrently. |  -  |
|**503** | Device authorization storage is unavailable (DEVICE_API_UNAVAILABLE). |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rotateDeviceApiKey**
> GenerateDeviceApiKey200Response rotateDeviceApiKey()

Omit the body to keep the current scopes. Supply a complete scopes array to replace them. The old key becomes invalid immediately and existing WebSockets for this device disconnect. 

### Example

```typescript
import {
    DeviceApi,
    Configuration,
    DeviceApiKeyRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Exact registered device ID. (default to undefined)
let deviceApiKeyRequest: DeviceApiKeyRequest; // (optional)

const { status, data } = await apiInstance.rotateDeviceApiKey(
    deviceId,
    deviceApiKeyRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceApiKeyRequest** | **DeviceApiKeyRequest**|  | |
| **deviceId** | [**string**] | Exact registered device ID. | defaults to undefined|


### Return type

**GenerateDeviceApiKey200Response**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Save results.api_key securely. This is the only response containing the secret. |  -  |
|**400** | INVALID_DEVICE_API_SCOPES for malformed input or empty, duplicate or unsupported scopes. |  -  |
|**401** | Missing or invalid administrator credentials. |  -  |
|**403** | DEVICE_API_NOT_CONFIGURED if required settings are missing, ACCESS_DENIED for a Device API credential, or CROSS_SITE_REQUEST_BLOCKED for an untrusted browser origin. |  -  |
|**404** | The device slot does not exist (DEVICE_NOT_FOUND). |  -  |
|**409** | DEVICE_API_KEY_CONFLICT if a key already exists on generation, no key exists on rotation or revocation, or the device or key changed concurrently. |  -  |
|**503** | Device authorization storage is unavailable (DEVICE_API_UNAVAILABLE). |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setDeviceProxy**
> SetDeviceProxy200Response setDeviceProxy(setDeviceProxyRequest)

Route this device\'s WhatsApp websocket and media through its own proxy. An empty `proxy_url` returns the device to `WHATSAPP_PROXY`. A connected device reconnects to apply the change (`reconnected: true`); otherwise the proxy applies at the next login. 

### Example

```typescript
import {
    DeviceApi,
    Configuration,
    SetDeviceProxyRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new DeviceApi(configuration);

let deviceId: string; //Device ID (default to undefined)
let setDeviceProxyRequest: SetDeviceProxyRequest; //

const { status, data } = await apiInstance.setDeviceProxy(
    deviceId,
    setDeviceProxyRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **setDeviceProxyRequest** | **SetDeviceProxyRequest**|  | |
| **deviceId** | [**string**] | Device ID | defaults to undefined|


### Return type

**SetDeviceProxy200Response**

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

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateDeviceWebhook**
> DeviceWebhookResponse updateDeviceWebhook(updateDeviceWebhookRequest)

Set a custom webhook configuration for a specific device. When set, webhook events for this device will be sent to this URL instead of the global webhook URL. Device-level `webhook_secret`, `webhook_events`, and `webhook_insecure_skip_verify` override the global webhook settings for this device.  Omit fields to keep their current values. Changing the URL list clears the signing secret and custom headers unless supplied again in this request. An empty URL restores global delivery. Use an empty secret or an empty header object to clear just those credentials. 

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

**DeviceWebhookResponse**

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

