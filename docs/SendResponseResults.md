# SendResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**message_id** | **string** | Omitted for scheduled sends | [optional] [default to undefined]
**status** | **string** |  | [optional] [default to undefined]
**schedule_id** | **string** | Scheduled sends only. Use it with the /send/schedules routes. | [optional] [default to undefined]
**scheduled_at** | **string** | Scheduled sends only. The first send time. | [optional] [default to undefined]
**next_run_at** | **string** | Scheduled sends only. When the worker sends next. | [optional] [default to undefined]

## Example

```typescript
import { SendResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: SendResponseResults = {
    message_id,
    status,
    schedule_id,
    scheduled_at,
    next_run_at,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
