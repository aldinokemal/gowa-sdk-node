# CheckDeviceProxy200ResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**proxy_url** | **string** | Tested proxy with credentials masked; empty for a direct connection | [optional] [default to undefined]
**reachable** | **boolean** |  | [optional] [default to undefined]
**status_code** | **number** | HTTP status WhatsApp Web answered with | [optional] [default to undefined]
**latency_ms** | **number** |  | [optional] [default to undefined]
**error** | **string** | Why the check failed, one of: host not found, timed out, connection refused, proxy refused the credentials, TLS handshake failed, connection failed | [optional] [default to undefined]

## Example

```typescript
import { CheckDeviceProxy200ResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: CheckDeviceProxy200ResponseResults = {
    proxy_url,
    reachable,
    status_code,
    latency_ms,
    error,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
