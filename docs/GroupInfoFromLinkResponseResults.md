# GroupInfoFromLinkResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**group_id** | **string** | The group ID | [optional] [default to undefined]
**name** | **string** | The group name | [optional] [default to undefined]
**topic** | **string** | The group topic/description | [optional] [default to undefined]
**created_at** | **string** | When the group was created | [optional] [default to undefined]
**participant_count** | **number** | Number of participants in the group | [optional] [default to undefined]
**is_locked** | **boolean** | Whether the group is locked (only admins can modify group info) | [optional] [default to undefined]
**is_announce** | **boolean** | Whether the group is in announce mode (only admins can send messages) | [optional] [default to undefined]
**is_ephemeral** | **boolean** | Whether the group has disappearing messages enabled | [optional] [default to undefined]
**description** | **string** | Additional description of the group | [optional] [default to undefined]

## Example

```typescript
import { GroupInfoFromLinkResponseResults } from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const instance: GroupInfoFromLinkResponseResults = {
    group_id,
    name,
    topic,
    created_at,
    participant_count,
    is_locked,
    is_announce,
    is_ephemeral,
    description,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
