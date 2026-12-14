# ScheduleOptions

After conversion to UTC, the year of `scheduled_at` and `end_at` must not exceed 9999. Optional fields that schedule the message instead of sending it now. Set `scheduled_at` to schedule; without it the message is sent immediately. A background worker sends it at the scheduled time, retrying while the device is offline or not logged in. Uploaded media is stored on the server until the schedule finishes. In multipart/form-data bodies, send `weekdays` as a repeated field (`weekdays=1`, `weekdays=3`). 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**scheduled_at** | **string** | RFC3339 time of the first send. Must be in the future. The first send always happens at this time, even if it falls outside &#x60;weekdays&#x60; or &#x60;day_of_month&#x60;; those set the repeats that follow. | [optional] [default to undefined]
**timezone** | **string** | IANA timezone used to compute recurring runs. Required when scheduled_at is set. | [optional] [default to undefined]
**recurrence** | **string** | How often to repeat the send | [optional] [default to RecurrenceEnum_Once]
**weekdays** | **Array&lt;number&gt;** | Days to send on, 0&#x3D;Sunday through 6&#x3D;Saturday. Required when recurrence is weekly. | [optional] [default to undefined]
**day_of_month** | **number** | Day of the month to send on, clamped to the month\&#39;s last day. Required when recurrence is monthly. | [optional] [default to undefined]
**end_at** | **string** | Recurring only. No sends happen after this time; must be after scheduled_at. | [optional] [default to undefined]
**occurrence_limit** | **number** | Recurring only. Stop after this many sends. | [optional] [default to undefined]

## Example

```typescript
import { ScheduleOptions } from '@aldinokemal2104/gowa-sdk-node';

const instance: ScheduleOptions = {
    scheduled_at,
    timezone,
    recurrence,
    weekdays,
    day_of_month,
    end_at,
    occurrence_limit,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
