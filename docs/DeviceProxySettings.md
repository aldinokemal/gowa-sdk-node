# DeviceProxySettings


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**device_id** | **string** |  | [optional] [default to undefined]
**proxy_url** | **string** | The device\&#39;s own proxy with credentials masked; empty when it uses the global proxy. | [optional] [default to undefined]
**effective_proxy_url** | **string** | What the connection uses, the device proxy, else WHATSAPP_PROXY, else empty (direct). Credentials masked. | [optional] [default to undefined]
**reconnected** | **boolean** | True when a connected device was reconnected to apply a change. | [optional] [default to undefined]

## Example

```typescript
import { DeviceProxySettings } from '@aldinokemal2104/gowa-sdk-node';

const instance: DeviceProxySettings = {
    device_id,
    proxy_url,
    effective_proxy_url,
    reconnected,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
