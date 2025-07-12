# BusinessProfileResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**jid** | **string** | Business account JID | [optional] [default to undefined]
**email** | **string** | Business email address | [optional] [default to undefined]
**address** | **string** | Business physical address | [optional] [default to undefined]
**categories** | [**Array&lt;BusinessProfileResponseResultsCategoriesInner&gt;**](BusinessProfileResponseResultsCategoriesInner.md) | Business categories | [optional] [default to undefined]
**profile_options** | **object** | Additional profile options | [optional] [default to undefined]
**business_hours_timezone** | **string** | Business hours timezone | [optional] [default to undefined]
**business_hours** | [**Array&lt;BusinessProfileResponseResultsBusinessHoursInner&gt;**](BusinessProfileResponseResultsBusinessHoursInner.md) | Business operating hours | [optional] [default to undefined]

## Example

```typescript
import { BusinessProfileResponseResults } from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const instance: BusinessProfileResponseResults = {
    jid,
    email,
    address,
    categories,
    profile_options,
    business_hours_timezone,
    business_hours,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
