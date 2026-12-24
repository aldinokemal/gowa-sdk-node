# SendLocationRequest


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
**phone** | **string** | Phone number with country code | [optional] [default to undefined]
**latitude** | **string** | Latitude coordinate | [optional] [default to undefined]
**longitude** | **string** | Longitude coordinate | [optional] [default to undefined]
**name** | **string** | Optional place name | [optional] [default to undefined]
**address** | **string** | Optional place address | [optional] [default to undefined]
**is_forwarded** | **boolean** | Whether this is a forwarded message | [optional] [default to undefined]
**duration** | **number** | Disappearing message duration in seconds. Allowed values: 0 (no expiry), 86400 (24h), 604800 (7d), 7776000 (90d). | [optional] [default to undefined]

## Example

```typescript
import { SendLocationRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: SendLocationRequest = {
    scheduled_at,
    timezone,
    recurrence,
    weekdays,
    day_of_month,
    end_at,
    occurrence_limit,
    phone,
    latitude,
    longitude,
    name,
    address,
    is_forwarded,
    duration,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
