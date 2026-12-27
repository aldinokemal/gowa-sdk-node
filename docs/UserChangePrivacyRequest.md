# UserChangePrivacyRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**setting** | **string** | Field of the privacy settings response to change. | [default to undefined]
**value** | **string** | Allowed values per setting: group_add, last_seen, status and profile accept all, contacts, contact_blacklist or none; read_receipts all or none; online all or match_last_seen; call_add all or known; messages all or contacts; defense on_standard or off; stickers contacts, contact_allowlist or none.  | [default to undefined]

## Example

```typescript
import { UserChangePrivacyRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: UserChangePrivacyRequest = {
    setting,
    value,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
