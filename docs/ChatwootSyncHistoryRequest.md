# ChatwootSyncHistoryRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**device_id** | **string** | Device ID to sync (uses CHATWOOT_DEVICE_ID if not specified) | [optional] [default to undefined]
**days_limit** | **number** | Number of days of history to sync | [optional] [default to 3]
**include_media** | **boolean** | Include media attachments in sync | [optional] [default to true]
**include_groups** | **boolean** | Include group chats in sync | [optional] [default to true]

## Example

```typescript
import { ChatwootSyncHistoryRequest } from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const instance: ChatwootSyncHistoryRequest = {
    device_id,
    days_limit,
    include_media,
    include_groups,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
