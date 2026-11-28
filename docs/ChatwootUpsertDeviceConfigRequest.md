# ChatwootUpsertDeviceConfigRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**chatwoot_url** | **string** |  | [default to undefined]
**account_id** | **number** |  | [default to undefined]
**inbox_id** | **number** |  | [default to undefined]
**api_token** | **string** | Chatwoot agent/bot API token. Required on create; empty (or the masked value) keeps the stored token on update. | [optional] [default to undefined]
**webhook_secret** | **string** | Webhook secret of this inbox\&#39;s API channel. When set it protects every webhook routed to this device (on &#x60;/chatwoot/webhook/{device_id}&#x60; and on the shared &#x60;/chatwoot/webhook&#x60;) instead of CHATWOOT_WEBHOOK_SECRET. Omit to keep the stored value; send an empty string to remove it. Never returned by the API.  | [optional] [default to undefined]
**enabled** | **boolean** |  | [optional] [default to true]

## Example

```typescript
import { ChatwootUpsertDeviceConfigRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: ChatwootUpsertDeviceConfigRequest = {
    chatwoot_url,
    account_id,
    inbox_id,
    api_token,
    webhook_secret,
    enabled,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
