# SendInteractiveReplyRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**phone** | **string** |  | [default to undefined]
**reply_message_id** | **string** | ID of the received business message, up to 128 UTF-8 bytes | [default to undefined]
**kind** | **string** | button and template_button (as reported in webhook interactive_reply.kind) are aliases of buttons and template | [default to undefined]
**selected_id** | **string** | Row or button ID, required for list, buttons and template. Up to 512 UTF-8 bytes. | [optional] [default to undefined]
**title** | **string** | Visible text of the chosen option, up to 1024 UTF-8 bytes | [default to undefined]
**description** | **string** | List row description, up to 1024 UTF-8 bytes (list only) | [optional] [default to undefined]
**index** | **number** | Template button position (template only) | [optional] [default to undefined]
**name** | **string** | Button name, required for native_flow. Up to 128 UTF-8 bytes. | [optional] [default to undefined]
**params_json** | **string** | Native-flow response parameters as a JSON object string (native_flow only), up to 8192 UTF-8 bytes. For quick_reply and single_select, provide params_json.id or selected_id. | [optional] [default to undefined]

## Example

```typescript
import { SendInteractiveReplyRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: SendInteractiveReplyRequest = {
    phone,
    reply_message_id,
    kind,
    selected_id,
    title,
    description,
    index,
    name,
    params_json,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
