# ChatwootApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**chatwootDeleteDeviceConfig**](#chatwootdeletedeviceconfig) | **DELETE** /devices/{device_id}/chatwoot/config | Delete a device\&#39;s Chatwoot config|
|[**chatwootDeviceWebhook**](#chatwootdevicewebhook) | **POST** /chatwoot/webhook/{device_id} | Per-device Chatwoot webhook endpoint|
|[**chatwootGetDeviceConfig**](#chatwootgetdeviceconfig) | **GET** /devices/{device_id}/chatwoot/config | Get a device\&#39;s Chatwoot config|
|[**chatwootListConfigs**](#chatwootlistconfigs) | **GET** /chatwoot/configs | List per-device Chatwoot configs|
|[**chatwootSyncHistory**](#chatwootsynchistory) | **POST** /chatwoot/sync | Sync message history to Chatwoot|
|[**chatwootSyncStatus**](#chatwootsyncstatus) | **GET** /chatwoot/sync/status | Get Chatwoot sync progress|
|[**chatwootUpsertDeviceConfig**](#chatwootupsertdeviceconfig) | **PUT** /devices/{device_id}/chatwoot/config | Create or update a device\&#39;s Chatwoot config|
|[**chatwootWebhook**](#chatwootwebhook) | **POST** /chatwoot/webhook | Chatwoot webhook endpoint|

# **chatwootDeleteDeviceConfig**
> ChatwootDeleteDeviceConfig200Response chatwootDeleteDeviceConfig()

Removes the device\'s Chatwoot routing config along with its stored message links (stale links would otherwise keep answering reverse lookups for the old destination after a rebind). 

### Example

```typescript
import {
    ChatwootApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatwootApi(configuration);

let deviceId: string; //Device ID (or WhatsApp JID) whose Chatwoot config is addressed (default to undefined)

const { status, data } = await apiInstance.chatwootDeleteDeviceConfig(
    deviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Device ID (or WhatsApp JID) whose Chatwoot config is addressed | defaults to undefined|


### Return type

**ChatwootDeleteDeviceConfig200Response**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Config deleted |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **chatwootDeviceWebhook**
> chatwootDeviceWebhook()

Per-device variant of the Chatwoot webhook: configure each device\'s Chatwoot inbox to POST here (the URL is returned as `webhook_url` by the device config endpoints) so agent replies route deterministically to that device. Route-by-config: in addition to the optional secret, the payload\'s account and inbox must match the device\'s stored config or the request is rejected with 401. Unknown device ids and non-message events are acknowledged with 200 and ignored. The request is authenticated like `/chatwoot/webhook`, with the device config\'s `webhook_secret` when it has one and CHATWOOT_WEBHOOK_SECRET otherwise. 

### Example

```typescript
import {
    ChatwootApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatwootApi(configuration);

let deviceId: string; //Device ID (or WhatsApp JID) the webhook is bound to (default to undefined)
let body: object; // (optional)

const { status, data } = await apiInstance.chatwootDeviceWebhook(
    deviceId,
    body
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **body** | **object**|  | |
| **deviceId** | [**string**] | Device ID (or WhatsApp JID) the webhook is bound to | defaults to undefined|


### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: Not defined


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Webhook processed (or acknowledged and ignored) |  -  |
|**401** | Invalid secret or signature, or payload account/inbox does not match the device\&#39;s config |  -  |
|**503** | The device\&#39;s config could not be read, so the request could not be authenticated, or an identical signed request is still being handled |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **chatwootGetDeviceConfig**
> ChatwootGetDeviceConfig200Response chatwootGetDeviceConfig()

Returns the per-device Chatwoot routing config (API token masked).

### Example

```typescript
import {
    ChatwootApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatwootApi(configuration);

let deviceId: string; //Device ID (or WhatsApp JID) whose Chatwoot config is addressed (default to undefined)

const { status, data } = await apiInstance.chatwootGetDeviceConfig(
    deviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **deviceId** | [**string**] | Device ID (or WhatsApp JID) whose Chatwoot config is addressed | defaults to undefined|


### Return type

**ChatwootGetDeviceConfig200Response**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Config retrieved |  -  |
|**404** | Device not found (DEVICE_NOT_FOUND) or no config for this device (CONFIG_NOT_FOUND) |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **chatwootListConfigs**
> ChatwootListConfigs200Response chatwootListConfigs()

Lists stored per-device Chatwoot routing configurations in device ID order. This management route is available when CHATWOOT_ENABLED is true and requires no device selector. Each row includes a masked API token and a boolean indicating whether a per-device webhook secret is set. 

### Example

```typescript
import {
    ChatwootApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatwootApi(configuration);

let limit: number; //Maximum number of matching items to return. Omit it or send 0 to return every item from `offset` onwards. (optional) (default to 0)
let offset: number; //Number of matching items to skip. (optional) (default to 0)

const { status, data } = await apiInstance.chatwootListConfigs(
    limit,
    offset
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **limit** | [**number**] | Maximum number of matching items to return. Omit it or send 0 to return every item from &#x60;offset&#x60; onwards. | (optional) defaults to 0|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|


### Return type

**ChatwootListConfigs200Response**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Configs retrieved |  -  |
|**400** | Invalid pagination parameters |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **chatwootSyncHistory**
> ChatwootSyncResponse chatwootSyncHistory()

Initiates a background sync of WhatsApp message history to Chatwoot. Messages from the configured number of days will be imported. This endpoint requires CHATWOOT_ENABLED=true in configuration. A device with an active Device API key cannot be synced manually. 

### Example

```typescript
import {
    ChatwootApi,
    Configuration,
    ChatwootSyncHistoryRequest
} from '@aldinokemal2104/gowa-sdk-node';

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
|**403** | The selected device is protected by a Device API key (ACCESS_DENIED). |  -  |
|**409** | Sync already in progress |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **chatwootSyncStatus**
> ChatwootSyncStatusResponse chatwootSyncStatus()

Returns the current sync progress for a device without a Device API key.

### Example

```typescript
import {
    ChatwootApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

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
|**403** | The selected device is protected by a Device API key (ACCESS_DENIED). |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **chatwootUpsertDeviceConfig**
> ChatwootUpsertDeviceConfig200Response chatwootUpsertDeviceConfig(chatwootUpsertDeviceConfigRequest)

Routes this device\'s messages to its own Chatwoot destination (URL + account + inbox + token) instead of the global CHATWOOT_* env config. The URL is canonicalized and validated (http/https only, no embedded credentials, hosts resolving to private/loopback/link-local/metadata addresses are rejected unless allowlisted via CHATWOOT_ALLOWED_HOSTS). On update, an empty `api_token` — or the masked value echoed back from a GET — keeps the stored token. Changing the routing identity (url/account/inbox) is rejected with 409 once the config has linked conversations; delete and recreate the config to rebind. With `auto_create` and no `inbox_id`, GOWA reuses the API-channel inbox whose webhook points at this device\'s webhook URL or creates one, then stores its id and signing secret. Set CHATWOOT_WEBHOOK_URL to a public HTTP(S) URL. Supply a new token when provisioning on a different server. An explicit `inbox_id` always selects manual setup. 

### Example

```typescript
import {
    ChatwootApi,
    Configuration,
    ChatwootUpsertDeviceConfigRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatwootApi(configuration);

let deviceId: string; //Device ID (or WhatsApp JID) whose Chatwoot config is addressed (default to undefined)
let chatwootUpsertDeviceConfigRequest: ChatwootUpsertDeviceConfigRequest; //

const { status, data } = await apiInstance.chatwootUpsertDeviceConfig(
    deviceId,
    chatwootUpsertDeviceConfigRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **chatwootUpsertDeviceConfigRequest** | **ChatwootUpsertDeviceConfigRequest**|  | |
| **deviceId** | [**string**] | Device ID (or WhatsApp JID) whose Chatwoot config is addressed | defaults to undefined|


### Return type

**ChatwootUpsertDeviceConfig200Response**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Config saved |  -  |
|**400** | Invalid request (VALIDATION_ERROR), rejected URL (INVALID_CHATWOOT_URL), or an &#x60;auto_create&#x60; refusal (WEBHOOK_URL_REQUIRED, CHATWOOT_UNAUTHORIZED) |  -  |
|**404** | Device not found |  -  |
|**409** | Routing identity change rejected while linked conversations exist (CONFIG_HAS_LINKED_CONVERSATIONS) |  -  |
|**502** | Chatwoot failed to resolve the inbox (CHATWOOT_UNAVAILABLE) |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **chatwootWebhook**
> chatwootWebhook()

Receives webhook events from Chatwoot and sends messages to WhatsApp. Configure this URL in your Chatwoot inbox webhook settings.  When CHATWOOT_WEBHOOK_SECRET is set the request must prove knowledge of it. Recommended: Chatwoot\'s own signature, sent by Chatwoot when the API channel has a webhook secret — `X-Chatwoot-Timestamp` (unix seconds) and `X-Chatwoot-Signature: sha256=<hex HMAC-SHA256 of \"<timestamp>.<raw body>\">`. The timestamp must be within CHATWOOT_WEBHOOK_SIGNATURE_TOLERANCE (5m by default) of the server clock. Also accepted: `X-Hub-Signature-256` (HMAC-SHA256 of the raw body), the secret in `X-Chatwoot-Webhook-Secret` or `X-Gowa-Chatwoot-Secret`, or the `secret` query parameter (discouraged: the secret then appears in URLs and logs).  The secret that applies is the secret of the device the payload is routed to: that device config\'s `webhook_secret` when it has one (the global secret is then not accepted for it), CHATWOOT_WEBHOOK_SECRET otherwise and when no device resolves. A Chatwoot-signed request that was already accepted (answered 2xx) inside the tolerance window is acknowledged with 200 and not acted on again. One that was answered with any other status is not remembered, so sending the identical request again is handled. 

### Example

```typescript
import {
    ChatwootApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatwootApi(configuration);

let xChatwootSignature: string; //Chatwoot signature: sha256=<hex HMAC-SHA256 of \"<timestamp>.<raw body>\" keyed with the webhook secret> (optional) (default to undefined)
let xChatwootTimestamp: string; //Unix time (seconds) the webhook was signed at (optional) (default to undefined)
let secret: string; //The webhook secret. Discouraged; prefer the signature headers. (optional) (default to undefined)
let body: object; // (optional)

const { status, data } = await apiInstance.chatwootWebhook(
    xChatwootSignature,
    xChatwootTimestamp,
    secret,
    body
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **body** | **object**|  | |
| **xChatwootSignature** | [**string**] | Chatwoot signature: sha256&#x3D;&lt;hex HMAC-SHA256 of \&quot;&lt;timestamp&gt;.&lt;raw body&gt;\&quot; keyed with the webhook secret&gt; | (optional) defaults to undefined|
| **xChatwootTimestamp** | [**string**] | Unix time (seconds) the webhook was signed at | (optional) defaults to undefined|
| **secret** | [**string**] | The webhook secret. Discouraged; prefer the signature headers. | (optional) defaults to undefined|


### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Webhook processed |  -  |
|**401** | Secret or signature missing or invalid for the device the request is routed to, or the signature timestamp is outside the tolerance window |  -  |
|**503** | Device not available, the routed device\&#39;s config could not be read, or an identical signed request is still being handled |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

