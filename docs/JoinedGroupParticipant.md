# JoinedGroupParticipant

Serialized `whatsmeow/types.GroupParticipant` in joined-group list payloads.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**JID** | **string** | Primary ID for the member (often &#x60;@lid&#x60;). | [optional] [default to undefined]
**PhoneNumber** | **string** | User JID string when known (e.g. &#x60;628...@s.whatsapp.net&#x60;); may be empty in edge cases. | [optional] [default to undefined]
**LID** | **string** |  | [optional] [default to undefined]
**IsAdmin** | **boolean** |  | [optional] [default to undefined]
**IsSuperAdmin** | **boolean** |  | [optional] [default to undefined]
**DisplayName** | **string** | Set for some anonymous / announcement cases; often empty. | [optional] [default to undefined]
**Error** | **number** |  | [optional] [default to undefined]
**AddRequest** | **object** |  | [optional] [default to undefined]

## Example

```typescript
import { JoinedGroupParticipant } from '@aldinokemal2104/gowa-sdk-node';

const instance: JoinedGroupParticipant = {
    JID,
    PhoneNumber,
    LID,
    IsAdmin,
    IsSuperAdmin,
    DisplayName,
    Error,
    AddRequest,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
