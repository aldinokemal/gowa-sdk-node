# UserApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**userAvatar**](#useravatar) | **GET** /user/avatar | User Avatar|
|[**userBusinessProfile**](#userbusinessprofile) | **GET** /user/business-profile | Get Business Profile Information|
|[**userChangeAvatar**](#userchangeavatar) | **POST** /user/avatar | User Change Avatar|
|[**userChangePushName**](#userchangepushname) | **POST** /user/pushname | User Change Push Name|
|[**userCheck**](#usercheck) | **GET** /user/check | Check if user is on WhatsApp|
|[**userInfo**](#userinfo) | **GET** /user/info | User Info|
|[**userMyContacts**](#usermycontacts) | **GET** /user/my/contacts | Get list of user contacts|
|[**userMyGroups**](#usermygroups) | **GET** /user/my/groups | User My List Groups|
|[**userMyNewsletter**](#usermynewsletter) | **GET** /user/my/newsletters | User My List Groups|
|[**userMyPrivacy**](#usermyprivacy) | **GET** /user/my/privacy | User My Privacy Setting|

# **userAvatar**
> UserAvatarResponse userAvatar()


### Example

```typescript
import {
    UserApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let phone: string; //Phone number with country code (optional) (default to undefined)
let isPreview: boolean; //Whether to fetch a preview of the avatar (optional) (default to undefined)
let isCommunity: boolean; //Whether to fetch a community avatar (optional) (default to undefined)

const { status, data } = await apiInstance.userAvatar(
    phone,
    isPreview,
    isCommunity
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **phone** | [**string**] | Phone number with country code | (optional) defaults to undefined|
| **isPreview** | [**boolean**] | Whether to fetch a preview of the avatar | (optional) defaults to undefined|
| **isCommunity** | [**boolean**] | Whether to fetch a community avatar | (optional) defaults to undefined|


### Return type

**UserAvatarResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userBusinessProfile**
> BusinessProfileResponse userBusinessProfile()

Retrieve detailed business profile information for a WhatsApp business account

### Example

```typescript
import {
    UserApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let phone: string; //Phone number with country code of the business account (default to undefined)

const { status, data } = await apiInstance.userBusinessProfile(
    phone
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **phone** | [**string**] | Phone number with country code of the business account | defaults to undefined|


### Return type

**BusinessProfileResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userChangeAvatar**
> GenericResponse userChangeAvatar()


### Example

```typescript
import {
    UserApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let avatar: File; //Avatar to send (optional) (default to undefined)

const { status, data } = await apiInstance.userChangeAvatar(
    avatar
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **avatar** | [**File**] | Avatar to send | (optional) defaults to undefined|


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userChangePushName**
> GenericResponse userChangePushName()

Update the display name (push name) shown to others in WhatsApp

### Example

```typescript
import {
    UserApi,
    Configuration,
    UserChangePushNameRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let userChangePushNameRequest: UserChangePushNameRequest; // (optional)

const { status, data } = await apiInstance.userChangePushName(
    userChangePushNameRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **userChangePushNameRequest** | **UserChangePushNameRequest**|  | |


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

# **userCheck**
> UserCheckResponse userCheck()


### Example

```typescript
import {
    UserApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let phone: string; //Phone number with country code (optional) (default to undefined)

const { status, data } = await apiInstance.userCheck(
    phone
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **phone** | [**string**] | Phone number with country code | (optional) defaults to undefined|


### Return type

**UserCheckResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userInfo**
> UserInfoResponse userInfo()


### Example

```typescript
import {
    UserApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let phone: string; //Phone number with country code (optional) (default to undefined)

const { status, data } = await apiInstance.userInfo(
    phone
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **phone** | [**string**] | Phone number with country code | (optional) defaults to undefined|


### Return type

**UserInfoResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userMyContacts**
> MyListContactsResponse userMyContacts()


### Example

```typescript
import {
    UserApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

const { status, data } = await apiInstance.userMyContacts();
```

### Parameters
This endpoint does not have any parameters.


### Return type

**MyListContactsResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userMyGroups**
> UserGroupResponse userMyGroups()


### Example

```typescript
import {
    UserApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

const { status, data } = await apiInstance.userMyGroups();
```

### Parameters
This endpoint does not have any parameters.


### Return type

**UserGroupResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userMyNewsletter**
> NewsletterResponse userMyNewsletter()


### Example

```typescript
import {
    UserApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

const { status, data } = await apiInstance.userMyNewsletter();
```

### Parameters
This endpoint does not have any parameters.


### Return type

**NewsletterResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **userMyPrivacy**
> UserPrivacyResponse userMyPrivacy()


### Example

```typescript
import {
    UserApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

const { status, data } = await apiInstance.userMyPrivacy();
```

### Parameters
This endpoint does not have any parameters.


### Return type

**UserPrivacyResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

