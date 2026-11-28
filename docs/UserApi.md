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
|[**userMyContactsDetailed**](#usermycontactsdetailed) | **GET** /user/my/contacts/detailed | Get list of user contacts with every contact name separate|
|[**userMyGroups**](#usermygroups) | **GET** /user/my/groups | User My List Groups|
|[**userMyNewsletter**](#usermynewsletter) | **GET** /user/my/newsletters | User My List Groups|
|[**userMyPrivacy**](#usermyprivacy) | **GET** /user/my/privacy | User My Privacy Setting|
|[**userSubscribePresence**](#usersubscribepresence) | **POST** /user/presence/subscribe | Subscribe to contact presence|

# **userAvatar**
> UserAvatarResponse userAvatar()


### Example

```typescript
import {
    UserApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let phone: string; //Phone number with country code (optional) (default to undefined)
let isPreview: boolean; //Whether to fetch a preview of the avatar (optional) (default to undefined)
let isCommunity: boolean; //Whether to fetch a community avatar (optional) (default to undefined)

const { status, data } = await apiInstance.userAvatar(
    xDeviceId,
    phone,
    isPreview,
    isCommunity
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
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
|**403** | AVATAR_HIDDEN: the contact hides the picture from this account (says nothing about whether one exists) |  -  |
|**404** | The contact has no profile picture (AVATAR_NOT_SET) or the device is unknown (DEVICE_NOT_FOUND). Check &#x60;code&#x60;, not only the status. |  -  |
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
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let phone: string; //Phone number with country code of the business account (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.userBusinessProfile(
    phone,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **phone** | [**string**] | Phone number with country code of the business account | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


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
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let avatar: File; //Avatar to send (optional) (default to undefined)

const { status, data } = await apiInstance.userChangeAvatar(
    xDeviceId,
    avatar
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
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
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let userChangePushNameRequest: UserChangePushNameRequest; // (optional)

const { status, data } = await apiInstance.userChangePushName(
    xDeviceId,
    userChangePushNameRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **userChangePushNameRequest** | **UserChangePushNameRequest**|  | |
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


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
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let phone: string; //Phone number with country code (optional) (default to undefined)

const { status, data } = await apiInstance.userCheck(
    xDeviceId,
    phone
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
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
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let phone: string; //Phone number with country code (optional) (default to undefined)

const { status, data } = await apiInstance.userInfo(
    xDeviceId,
    phone
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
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
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.userMyContacts(
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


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

# **userMyContactsDetailed**
> MyListContactsDetailedResponse userMyContactsDetailed()

Lists the person contacts in the device\'s contact store. Unlike `/user/my/contacts`, which returns one preferred display name, each name (`full_name`, `first_name`, `push_name`, `business_name`) is returned as stored in its own field and omitted when blank. `lid` is set only when the device\'s LID store maps the contact\'s phone-number JID. Groups, broadcast lists and newsletters are excluded. Rows are sorted by `jid`. 

### Example

```typescript
import {
    UserApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.userMyContactsDetailed(
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**MyListContactsDetailedResponse**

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

Get all groups that the authenticated user has joined.  ⚠️ **Known Limitation**: This endpoint returns a maximum of 500 groups due to a WhatsApp protocol limitation. The underlying whatsmeow library\'s `GetJoinedGroups()` function sends a single query to WhatsApp servers, which enforces this limit. This is not a bug in this API - it\'s a constraint imposed by WhatsApp\'s multi-device protocol. Users with more than 500 groups will only receive the first 500 groups.  For more details, see: https://github.com/tulir/whatsmeow/blob/main/group.go 

### Example

```typescript
import {
    UserApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.userMyGroups(
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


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
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.userMyNewsletter(
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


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
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.userMyPrivacy(
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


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

# **userSubscribePresence**
> UserSubscribePresence200Response userSubscribePresence(userSubscribePresenceRequest)

Subscribe the selected logged-in device to an individual contact\'s online/offline updates. Updates arrive through presence webhooks. For continuous tracking, set WHATSAPP_PRESENCE_ON_CONNECT=available and WHATSAPP_PRESENCE_PULSE_ENABLED=false. Keeping the device available suppresses phone push notifications. 

### Example

```typescript
import {
    UserApi,
    Configuration,
    UserSubscribePresenceRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new UserApi(configuration);

let userSubscribePresenceRequest: UserSubscribePresenceRequest; //
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.userSubscribePresence(
    userSubscribePresenceRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **userSubscribePresenceRequest** | **UserSubscribePresenceRequest**|  | |
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**UserSubscribePresence200Response**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Subscription accepted. This does not guarantee contact presence delivery. |  -  |
|**400** | Bad Request |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

