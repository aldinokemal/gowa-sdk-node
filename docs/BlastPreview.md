# BlastPreview


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**sender_ref** | **string** | Opaque reference to the sending account in this slot. Only a full preview on a paired slot returns it. It grants no access. | [optional] [default to undefined]
**total** | **number** |  | [default to undefined]
**valid** | **number** |  | [default to undefined]
**invalid** | **number** |  | [default to undefined]
**estimated_duration_seconds** | **number** | Minimum estimate from intervals alone, calculated as &#x60;max(0, valid - 1) * interval_seconds&#x60;.  | [default to undefined]
**variables** | **Array&lt;string&gt;** | CSV headers available as template variables, including phone. | [default to undefined]
**previews** | [**Array&lt;BlastPreviewPreviewsInner&gt;**](BlastPreviewPreviewsInner.md) | Rendered messages for the first valid rows. Empty for a CSV-only preview. | [default to undefined]
**errors** | [**Array&lt;BlastPreviewErrorsInner&gt;**](BlastPreviewErrorsInner.md) | First 20 row errors. All invalid rows count toward &#x60;invalid&#x60;. | [default to undefined]

## Example

```typescript
import { BlastPreview } from '@aldinokemal2104/gowa-sdk-node';

const instance: BlastPreview = {
    sender_ref,
    total,
    valid,
    invalid,
    estimated_duration_seconds,
    variables,
    previews,
    errors,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
