# GroupInfoResponseResults

Group summary and settings. Members are not included; read them from GET /group/participants.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**jid** | **string** |  | [default to undefined]
**name** | **string** |  | [default to undefined]
**name_set_at** | **string** |  | [optional] [default to undefined]
**topic** | **string** |  | [optional] [default to undefined]
**topic_set_at** | **string** |  | [optional] [default to undefined]
**topic_deleted** | **boolean** |  | [optional] [default to undefined]
**owner_jid** | **string** |  | [optional] [default to undefined]
**owner_pn** | **string** | Owner phone JID when WhatsApp sends it next to a LID owner | [optional] [default to undefined]
**created_at** | **string** |  | [default to undefined]
**creator_country_code** | **string** |  | [optional] [default to undefined]
**participant_count** | **number** |  | [default to undefined]
**admin_count** | **number** |  | [default to undefined]
**is_locked** | **boolean** | Only admins can edit group info | [optional] [default to undefined]
**is_announce** | **boolean** | Only admins can send messages | [optional] [default to undefined]
**is_ephemeral** | **boolean** |  | [optional] [default to undefined]
**disappearing_timer** | **number** | Disappearing messages timer in seconds | [optional] [default to undefined]
**is_incognito** | **boolean** |  | [optional] [default to undefined]
**is_join_approval_required** | **boolean** |  | [optional] [default to undefined]
**member_add_mode** | **string** |  | [optional] [default to undefined]
**addressing_mode** | **string** |  | [optional] [default to undefined]
**is_parent** | **boolean** | The group is a community | [optional] [default to undefined]
**linked_parent_jid** | **string** | Community this group belongs to | [optional] [default to undefined]
**is_default_sub_group** | **boolean** |  | [optional] [default to undefined]
**is_suspended** | **boolean** |  | [optional] [default to undefined]

## Example

```typescript
import { GroupInfoResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: GroupInfoResponseResults = {
    jid,
    name,
    name_set_at,
    topic,
    topic_set_at,
    topic_deleted,
    owner_jid,
    owner_pn,
    created_at,
    creator_country_code,
    participant_count,
    admin_count,
    is_locked,
    is_announce,
    is_ephemeral,
    disappearing_timer,
    is_incognito,
    is_join_approval_required,
    member_add_mode,
    addressing_mode,
    is_parent,
    linked_parent_jid,
    is_default_sub_group,
    is_suspended,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
