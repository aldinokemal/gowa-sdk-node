# BlastSummary


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  | [default to undefined]
**name** | **string** |  | [default to undefined]
**message_type** | **string** |  | [default to undefined]
**interval_seconds** | **number** |  | [default to undefined]
**scheduled_at** | **string** | Scheduled start time, or creation time when queued to send now. | [default to undefined]
**created_at** | **string** |  | [default to undefined]
**updated_at** | **string** |  | [default to undefined]
**status** | [**BlastStatus**](BlastStatus.md) |  | [default to undefined]
**total** | **number** |  | [default to undefined]
**pending** | **number** |  | [default to undefined]
**sending** | **number** |  | [default to undefined]
**sent** | **number** |  | [default to undefined]
**failed** | **number** |  | [default to undefined]
**unknown** | **number** |  | [default to undefined]
**cancelled** | **number** |  | [default to undefined]
**last_error** | **string** | Most recent error associated with the Blast, when present. | [optional] [default to undefined]

## Example

```typescript
import { BlastSummary } from '@aldinokemal2104/gowa-sdk-node';

const instance: BlastSummary = {
    id,
    name,
    message_type,
    interval_seconds,
    scheduled_at,
    created_at,
    updated_at,
    status,
    total,
    pending,
    sending,
    sent,
    failed,
    unknown,
    cancelled,
    last_error,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
