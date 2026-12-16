# SendLinkRequest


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
**link** | **string** | Link to send | [optional] [default to undefined]
**preview_title** | **string** | A nonempty preview field replaces automatic metadata. Leave all three empty or omit them for automatic previews. | [optional] [default to undefined]
**preview_description** | **string** | Description for a custom link preview. | [optional] [default to undefined]
**preview_thumbnail_url** | **string** | Public HTTP or HTTPS URL for a JPEG, PNG or WebP thumbnail. URLs with user information require HTTPS. | [optional] [default to undefined]
**caption** | **string** | Caption to send | [optional] [default to undefined]
**is_forwarded** | **boolean** | Whether this is a forwarded message | [optional] [default to undefined]
**duration** | **number** | Disappearing message duration in seconds. Allowed values: 0 (no expiry), 86400 (24h), 604800 (7d), 7776000 (90d). | [optional] [default to undefined]

## Example

```typescript
import { SendLinkRequest } from '@aldinokemal2104/gowa-sdk-node';

const instance: SendLinkRequest = {
    scheduled_at,
    timezone,
    recurrence,
    weekdays,
    day_of_month,
    end_at,
    occurrence_limit,
    phone,
    link,
    preview_title,
    preview_description,
    preview_thumbnail_url,
    caption,
    is_forwarded,
    duration,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
