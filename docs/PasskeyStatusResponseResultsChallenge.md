# PasskeyStatusResponseResultsChallenge

WebAuthn assertion request options (PublicKeyCredentialRequestOptions JSON, base64url-encoded binary fields)

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**challenge** | **string** |  | [optional] [default to undefined]
**timeout** | **number** |  | [optional] [default to undefined]
**rpId** | **string** |  | [optional] [default to undefined]
**allowCredentials** | [**Array&lt;PasskeyStatusResponseResultsChallengeAllowCredentialsInner&gt;**](PasskeyStatusResponseResultsChallengeAllowCredentialsInner.md) |  | [optional] [default to undefined]
**userVerification** | **string** |  | [optional] [default to undefined]

## Example

```typescript
import { PasskeyStatusResponseResultsChallenge } from '@aldinokemal2104/gowa-sdk-node';

const instance: PasskeyStatusResponseResultsChallenge = {
    challenge,
    timeout,
    rpId,
    allowCredentials,
    userVerification,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
