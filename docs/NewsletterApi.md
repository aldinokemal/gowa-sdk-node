# NewsletterApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**unfollowNewsletter**](#unfollownewsletter) | **POST** /newsletter/unfollow | Unfollow newsletter|

# **unfollowNewsletter**
> GenericResponse unfollowNewsletter()


### Example

```typescript
import {
    NewsletterApi,
    Configuration,
    UnfollowNewsletterRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let unfollowNewsletterRequest: UnfollowNewsletterRequest; // (optional)

const { status, data } = await apiInstance.unfollowNewsletter(
    unfollowNewsletterRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **unfollowNewsletterRequest** | **UnfollowNewsletterRequest**|  | |


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

