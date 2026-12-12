# AppApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**appInfo**](#appinfo) | **GET** /app/info | Get server metadata|
|[**appMetrics**](#appmetrics) | **GET** /app/metrics | Get server health metrics|
|[**health**](#health) | **GET** /health | Health check|
|[**prometheusMetrics**](#prometheusmetrics) | **GET** /metrics | Prometheus metrics|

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

# **prometheusMetrics**
> string prometheusMetrics()

Instance and per-device metrics in the Prometheus text exposition format, behind the same Basic Auth as the API. Includes `gowa_device_connected` and `gowa_device_logged_in` per `device_id`, `gowa_messages_sent_total` and `gowa_messages_received_total` per `device_id`, `gowa_webhook_deliveries_total` per `result`, `gowa_webhook_attempts_total`, `gowa_send_idempotent_replays_total`, folder and disk usage, and process memory. Counters reset on restart. 

### Example

```typescript
import {
    AppApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new AppApi(configuration);

const { status, data } = await apiInstance.prometheusMetrics();
```

### Parameters
This endpoint does not have any parameters.


### Return type

**string**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

