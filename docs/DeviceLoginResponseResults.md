# DeviceLoginResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**device_id** | **string** |  | [optional] [default to undefined]
**qr_link** | **string** | QR image URL under /statics. While any key is active, use the full signed URL with the same Authorization header. A Device API key needs whatsapp:session. Otherwise send Basic Auth when statics_require_auth is true. | [optional] [default to undefined]
**qr_duration** | **number** |  | [optional] [default to undefined]

## Example

```typescript
import { DeviceLoginResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: DeviceLoginResponseResults = {
    device_id,
    qr_link,
    qr_duration,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
