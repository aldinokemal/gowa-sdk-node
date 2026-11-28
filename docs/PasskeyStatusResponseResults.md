# PasskeyStatusResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**device_id** | **string** |  | [optional] [default to undefined]
**status** | **string** |  | [optional] [default to undefined]
**challenge** | [**PasskeyStatusResponseResultsChallenge**](PasskeyStatusResponseResultsChallenge.md) |  | [optional] [default to undefined]
**code** | **string** | Pairing confirmation code (set while awaiting confirmation) | [optional] [default to undefined]
**skip_handoff_ux** | **boolean** |  | [optional] [default to undefined]

## Example

```typescript
import { PasskeyStatusResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: PasskeyStatusResponseResults = {
    device_id,
    status,
    challenge,
    code,
    skip_handoff_ux,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
