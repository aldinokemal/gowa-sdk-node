# SendLocationRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**phone** | **string** | Phone number with country code | [optional] [default to undefined]
**latitude** | **string** | Latitude coordinate | [optional] [default to undefined]
**longitude** | **string** | Longitude coordinate | [optional] [default to undefined]
**is_forwarded** | **boolean** | Whether this is a forwarded message | [optional] [default to undefined]
**duration** | **number** | Disappearing message duration in seconds (optional) | [optional] [default to undefined]

## Example

```typescript
import { SendLocationRequest } from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const instance: SendLocationRequest = {
    phone,
    latitude,
    longitude,
    is_forwarded,
    duration,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
