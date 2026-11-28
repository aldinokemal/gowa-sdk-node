# UserMyGroupItem

One joined group as serialized `whatsmeow/types.GroupInfo`. Embedded structs are flattened; field names stay PascalCase (Go default JSON). 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**JID** | **string** |  | [optional] [default to undefined]
**OwnerJID** | **string** |  | [optional] [default to undefined]
**OwnerPN** | **string** |  | [optional] [default to undefined]
**Name** | **string** |  | [optional] [default to undefined]
**NameSetAt** | **string** |  | [optional] [default to undefined]
**NameSetBy** | **string** |  | [optional] [default to undefined]
**NameSetByPN** | **string** |  | [optional] [default to undefined]
**GroupCreated** | **string** |  | [optional] [default to undefined]
**CreatorCountryCode** | **string** |  | [optional] [default to undefined]
**ParticipantVersionID** | **string** |  | [optional] [default to undefined]
**ParticipantCount** | **number** |  | [optional] [default to undefined]
**Participants** | [**Array&lt;JoinedGroupParticipant&gt;**](JoinedGroupParticipant.md) |  | [optional] [default to undefined]
**MemberAddMode** | **string** |  | [optional] [default to undefined]
**Suspended** | **boolean** |  | [optional] [default to undefined]
**AddressingMode** | **string** |  | [optional] [default to undefined]
**IsLocked** | **boolean** |  | [optional] [default to undefined]
**IsAnnounce** | **boolean** |  | [optional] [default to undefined]
**AnnounceVersionID** | **string** |  | [optional] [default to undefined]
**IsEphemeral** | **boolean** |  | [optional] [default to undefined]
**DisappearingTimer** | **number** |  | [optional] [default to undefined]
**IsIncognito** | **boolean** |  | [optional] [default to undefined]
**IsJoinApprovalRequired** | **boolean** |  | [optional] [default to undefined]
**DefaultMembershipApprovalMode** | **string** |  | [optional] [default to undefined]
**IsParent** | **boolean** |  | [optional] [default to undefined]
**LinkedParentJID** | **string** |  | [optional] [default to undefined]
**IsDefaultSubGroup** | **boolean** |  | [optional] [default to undefined]
**Topic** | **string** |  | [optional] [default to undefined]
**TopicID** | **string** |  | [optional] [default to undefined]
**TopicDeleted** | **boolean** |  | [optional] [default to undefined]
**TopicSetAt** | **string** |  | [optional] [default to undefined]
**TopicSetBy** | **string** |  | [optional] [default to undefined]
**TopicSetByPN** | **string** |  | [optional] [default to undefined]

## Example

```typescript
import { UserMyGroupItem } from '@aldinokemal2104/gowa-sdk-node';

const instance: UserMyGroupItem = {
    JID,
    OwnerJID,
    OwnerPN,
    Name,
    NameSetAt,
    NameSetBy,
    NameSetByPN,
    GroupCreated,
    CreatorCountryCode,
    ParticipantVersionID,
    ParticipantCount,
    Participants,
    MemberAddMode,
    Suspended,
    AddressingMode,
    IsLocked,
    IsAnnounce,
    AnnounceVersionID,
    IsEphemeral,
    DisappearingTimer,
    IsIncognito,
    IsJoinApprovalRequired,
    DefaultMembershipApprovalMode,
    IsParent,
    LinkedParentJID,
    IsDefaultSubGroup,
    Topic,
    TopicID,
    TopicDeleted,
    TopicSetAt,
    TopicSetBy,
    TopicSetByPN,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
