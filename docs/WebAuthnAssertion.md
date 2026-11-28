# WebAuthnAssertion

WebAuthn assertion in PublicKeyCredential.toJSON() format (binary fields base64url-encoded without padding)

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  | [default to undefined]
**rawId** | **string** |  | [default to undefined]
**type** | **string** |  | [default to undefined]
**response** | [**WebAuthnAssertionResponse**](WebAuthnAssertionResponse.md) |  | [default to undefined]

## Example

```typescript
import { WebAuthnAssertion } from '@aldinokemal2104/gowa-sdk-node';

const instance: WebAuthnAssertion = {
    id,
    rawId,
    type,
    response,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
