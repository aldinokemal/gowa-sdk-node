# Schedule


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  | [optional] [default to undefined]
**message_type** | **string** |  | [optional] [default to undefined]
**phone** | **string** |  | [optional] [default to undefined]
**summary** | **string** | Short preview of the message | [optional] [default to undefined]
**status** | **string** | - &#x60;active&#x60;: waiting for its next run - &#x60;running&#x60;: claimed by the worker and sending - &#x60;paused&#x60;: held until resumed - &#x60;completed&#x60;: no runs left - &#x60;failed&#x60;: gave up after retries or a validation error - &#x60;cancelled&#x60;: cancelled by the user  | [optional] [default to undefined]
**scheduled_at** | **string** |  | [optional] [default to undefined]
**next_run_at** | **string** | Omitted when no run is left | [optional] [default to undefined]
**timezone** | **string** |  | [optional] [default to undefined]
**recurrence** | **string** |  | [optional] [default to undefined]
**weekdays** | **Array&lt;number&gt;** |  | [optional] [default to undefined]
**day_of_month** | **number** |  | [optional] [default to undefined]
**end_at** | **string** |  | [optional] [default to undefined]
**occurrence_limit** | **number** |  | [optional] [default to undefined]
**occurrence_count** | **number** | Number of successful sends so far | [optional] [default to undefined]
**attempts** | **number** | Failed attempts for the current run | [optional] [default to undefined]
**last_run_at** | **string** |  | [optional] [default to undefined]
**last_message_id** | **string** |  | [optional] [default to undefined]
**last_error** | **string** |  | [optional] [default to undefined]
**created_at** | **string** |  | [optional] [default to undefined]
**updated_at** | **string** |  | [optional] [default to undefined]

## Example

```typescript
import { Schedule } from '@aldinokemal2104/gowa-sdk-node';

const instance: Schedule = {
    id,
    message_type,
    phone,
    summary,
    status,
    scheduled_at,
    next_run_at,
    timezone,
    recurrence,
    weekdays,
    day_of_month,
    end_at,
    occurrence_limit,
    occurrence_count,
    attempts,
    last_run_at,
    last_message_id,
    last_error,
    created_at,
    updated_at,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
