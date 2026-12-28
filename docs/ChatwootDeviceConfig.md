# ChatwootDeviceConfig

Per-device Chatwoot routing config (API token masked on every read)

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**device_id** | **string** |  | [optional] [default to undefined]
**device_jid** | **string** | WhatsApp JID of the device; stamped automatically at login (empty before pairing) | [optional] [default to undefined]
**chatwoot_url** | **string** |  | [optional] [default to undefined]
**account_id** | **number** |  | [optional] [default to undefined]
**inbox_id** | **number** |  | [optional] [default to undefined]
**api_token** | **string** | An empty token stays empty. A set token is masked as **** with a four-character suffix for tokens longer than four characters. | [optional] [default to undefined]
**enabled** | **boolean** |  | [optional] [default to undefined]
**webhook_url** | **string** | URL to set on this device\&#39;s Chatwoot inbox so agent replies route back to this device | [optional] [default to undefined]
**webhook_secret_set** | **boolean** | Whether this device has its own webhook secret (the secret itself is never returned) | [optional] [default to undefined]
**sign_msg** | **boolean** | This device\&#39;s agent signature setting, or null while CHATWOOT_SIGN_MSG applies | [optional] [default to undefined]
**sign_delimiter** | **string** | This device\&#39;s signature delimiter, or null while CHATWOOT_SIGN_DELIMITER applies | [optional] [default to undefined]
**inbox_created** | **boolean** | Only on a PUT with &#x60;auto_create&#x60; that resolved the inbox; true when a new inbox was created | [optional] [default to undefined]
**created_at** | **string** |  | [optional] [default to undefined]
**updated_at** | **string** |  | [optional] [default to undefined]

## Example

```typescript
import { ChatwootDeviceConfig } from '@aldinokemal2104/gowa-sdk-node';

const instance: ChatwootDeviceConfig = {
    device_id,
    device_jid,
    chatwoot_url,
    account_id,
    inbox_id,
    api_token,
    enabled,
    webhook_url,
    webhook_secret_set,
    sign_msg,
    sign_delimiter,
    inbox_created,
    created_at,
    updated_at,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
