# SendPollRequest


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**phone** | **string** | The WhatsApp phone number to send the poll to, including the \&#39;@s.whatsapp.net\&#39; suffix. | [default to undefined]
**question** | **string** | The question for the poll. | [default to undefined]
**_options** | **Array&lt;string&gt;** | The options for the poll. | [default to undefined]
**max_answer** | **number** | The maximum number of answers allowed for the poll. | [default to undefined]
**duration** | **number** | Disappearing message duration in seconds (optional) | [optional] [default to undefined]

## Example

```typescript
import { SendPollRequest } from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const instance: SendPollRequest = {
    phone,
    question,
    _options,
    max_answer,
    duration,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
