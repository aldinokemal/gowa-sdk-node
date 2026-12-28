# ChatwootUpsertDeviceConfigRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**chatwoot_url** | **string** |  | [default to undefined]
**account_id** | **number** |  | [default to undefined]
**inbox_id** | **number** | Required unless &#x60;auto_create&#x60; is true. | [optional] [default to undefined]
**auto_create** | **boolean** | Find or create this device\&#39;s API-channel inbox when &#x60;inbox_id&#x60; is omitted. A config already bound on the same server and account keeps its inbox.  | [optional] [default to false]
**inbox_name** | **string** | Name for an inbox created by &#x60;auto_create&#x60;. Defaults to &#x60;WhatsApp &lt;number&gt;&#x60;. | [optional] [default to undefined]
**api_token** | **string** | Required on create and when provisioning on a different server. Otherwise an empty or masked value keeps the stored token. Creating an inbox and reading its signing secret require administrator access.  | [optional] [default to undefined]
**webhook_secret** | **string** | Webhook secret of this inbox\&#39;s API channel. When set it protects every webhook routed to this device (on &#x60;/chatwoot/webhook/{device_id}&#x60; and on the shared &#x60;/chatwoot/webhook&#x60;) instead of CHATWOOT_WEBHOOK_SECRET. Omit to keep an existing binding\&#39;s secret or use the resolved inbox secret during automatic setup. If Chatwoot omits that secret, supply it explicitly or the save fails with CHATWOOT_UNAUTHORIZED. An empty string clears the device secret and requires a configured global secret during automatic setup. Never returned by the API.  | [optional] [default to undefined]
**sign_msg** | **boolean** | Prefix agent replies sent from this device with the agent\&#39;s name. Replaces CHATWOOT_SIGN_MSG. Omitted keeps the stored value; null goes back to the global setting. | [optional] [default to undefined]
**sign_delimiter** | **string** | Text between the agent\&#39;s name and the reply; a literal &#x60;\\n&#x60; is a line break. Replaces CHATWOOT_SIGN_DELIMITER. Omitted keeps the stored value; null goes back to the global setting. | [optional] [default to undefined]
**enabled** | **boolean** |  | [optional] [default to true]

## Example

```typescript
import { ChatwootUpsertDeviceConfigRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: ChatwootUpsertDeviceConfigRequest = {
    chatwoot_url,
    account_id,
    inbox_id,
    auto_create,
    inbox_name,
    api_token,
    webhook_secret,
    sign_msg,
    sign_delimiter,
    enabled,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
