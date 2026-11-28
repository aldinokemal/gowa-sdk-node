# NewsletterApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**downloadNewsletterMessageMedia**](#downloadnewslettermessagemedia) | **GET** /newsletter/messages/{server_id}/download | Download media from a newsletter message|
|[**followNewsletter**](#follownewsletter) | **POST** /newsletter/follow | Follow newsletter|
|[**getNewsletterInfo**](#getnewsletterinfo) | **GET** /newsletter/info | Get newsletter (channel) metadata|
|[**getNewsletterMessageUpdates**](#getnewslettermessageupdates) | **GET** /newsletter/message-updates | Get newsletter message counters|
|[**getNewsletterMessages**](#getnewslettermessages) | **GET** /newsletter/messages | Get latest newsletter (channel) messages|
|[**listNewsletterLiveUpdates**](#listnewsletterliveupdates) | **GET** /newsletter/live-updates | List live updates subscriptions of the device|
|[**searchNewsletterDirectory**](#searchnewsletterdirectory) | **GET** /newsletter/directory | Browse or search the public channel directory|
|[**subscribeNewsletterLiveUpdates**](#subscribenewsletterliveupdates) | **POST** /newsletter/live-updates | Subscribe to newsletter live updates|
|[**unfollowNewsletter**](#unfollownewsletter) | **POST** /newsletter/unfollow | Unfollow newsletter|
|[**unsubscribeNewsletterLiveUpdates**](#unsubscribenewsletterliveupdates) | **DELETE** /newsletter/live-updates | Stop renewing newsletter live updates|

# **downloadNewsletterMessageMedia**
> NewsletterMediaDownloadResponse downloadNewsletterMessageMedia()

Fetches one newsletter message directly from WhatsApp by server ID, downloads its media to the server\'s statics directory, and returns the saved file metadata and public URL. Supported media types are images, videos, video notes, audio, documents, and stickers. 

### Example

```typescript
import {
    NewsletterApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let serverId: number; //Newsletter message server ID returned by GET /newsletter/messages (default to undefined)
let newsletterId: string; //Newsletter JID containing the message (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.downloadNewsletterMessageMedia(
    serverId,
    newsletterId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **serverId** | [**number**] | Newsletter message server ID returned by GET /newsletter/messages | defaults to undefined|
| **newsletterId** | [**string**] | Newsletter JID containing the message | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**NewsletterMediaDownloadResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Media downloaded successfully |  -  |
|**400** | Bad Request |  -  |
|**500** | Message lookup or media download failed |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **followNewsletter**
> GenericResponse followNewsletter()


### Example

```typescript
import {
    NewsletterApi,
    Configuration,
    FollowNewsletterRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let followNewsletterRequest: FollowNewsletterRequest; // (optional)

const { status, data } = await apiInstance.followNewsletter(
    xDeviceId,
    followNewsletterRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **followNewsletterRequest** | **FollowNewsletterRequest**|  | |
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

# **getNewsletterInfo**
> NewsletterInfoResponse getNewsletterInfo()

Returns the channel metadata (name, description, subscribers count, verification, picture, invite code, state). Provide exactly one of `newsletter_id` or `invite`. Neither requires following the channel; `viewer_metadata` is null when WhatsApp does not return viewer-specific metadata. 

### Example

```typescript
import {
    NewsletterApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let newsletterId: string; // (optional) (default to undefined)
let invite: string; //Channel invite link (https://whatsapp.com/channel/...) or just the code (optional) (default to undefined)

const { status, data } = await apiInstance.getNewsletterInfo(
    xDeviceId,
    newsletterId,
    invite
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **newsletterId** | [**string**] |  | (optional) defaults to undefined|
| **invite** | [**string**] | Channel invite link (https://whatsapp.com/channel/...) or just the code | (optional) defaults to undefined|


### Return type

**NewsletterInfoResponse**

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

# **getNewsletterMessageUpdates**
> NewsletterMessagesResponse getNewsletterMessageUpdates()

Returns only the counters (forwards and reactions per emoji) of the messages after `after`, without message content. Cheaper than re-fetching messages to refresh engagement. Does not require following. 

### Example

```typescript
import {
    NewsletterApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let newsletterId: string; // (default to undefined)
let after: number; //Return updates for messages with a server ID greater than this one (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let count: number; // (optional) (default to 50)
let since: number; //Unix timestamp (seconds); only messages updated after it (optional) (default to undefined)

const { status, data } = await apiInstance.getNewsletterMessageUpdates(
    newsletterId,
    after,
    xDeviceId,
    count,
    since
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **newsletterId** | [**string**] |  | defaults to undefined|
| **after** | [**number**] | Return updates for messages with a server ID greater than this one | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **count** | [**number**] |  | (optional) defaults to 50|
| **since** | [**number**] | Unix timestamp (seconds); only messages updated after it | (optional) defaults to undefined|


### Return type

**NewsletterMessagesResponse**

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

# **getNewsletterMessages**
> NewsletterMessagesResponse getNewsletterMessages()

Fetches the latest messages posted in a newsletter (channel) directly from WhatsApp servers. Following the channel is not required. The server keeps roughly the last 30 days of posts; `views_count` is only reported to channel admins and is 0 otherwise. 

### Example

```typescript
import {
    NewsletterApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let newsletterId: string; // (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let count: number; //Number of messages to return (default 50, max 100) (optional) (default to 50)
let before: number; //Fetch messages older than this message server ID, used for pagination (optional) (default to undefined)

const { status, data } = await apiInstance.getNewsletterMessages(
    newsletterId,
    xDeviceId,
    count,
    before
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **newsletterId** | [**string**] |  | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **count** | [**number**] | Number of messages to return (default 50, max 100) | (optional) defaults to 50|
| **before** | [**number**] | Fetch messages older than this message server ID, used for pagination | (optional) defaults to undefined|


### Return type

**NewsletterMessagesResponse**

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

# **listNewsletterLiveUpdates**
> NewsletterLiveUpdatesListResponse listNewsletterLiveUpdates()


### Example

```typescript
import {
    NewsletterApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.listNewsletterLiveUpdates(
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**NewsletterLiveUpdatesListResponse**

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

# **searchNewsletterDirectory**
> NewsletterDirectoryResponse searchNewsletterDirectory()

Mirrors the \"Find channels\" screen of the official clients. Without `search_text` it browses a `view` and requires at least one country code; with `search_text` it searches channels by name (country codes are not supported by the search). Paginate with `cursor` while `has_more` is true. Uses undocumented WhatsApp queries captured from WhatsApp Web, which may change without notice. 

### Example

```typescript
import {
    NewsletterApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let view: 'RECOMMENDED' | 'TRENDING' | 'POPULAR' | 'NEW' | 'FEATURED'; // (optional) (default to 'RECOMMENDED')
let searchText: string; // (optional) (default to undefined)
let countryCodes: Array<string>; //ISO 3166-1 alpha-2 codes, repeated or comma separated. Required when browsing a view. (optional) (default to undefined)
let categories: Array<'BUSINESS' | 'ENTERTAINMENT' | 'LIFESTYLE' | 'NEWS' | 'ORGANIZATIONS' | 'PEOPLE' | 'SPORTS'>; // (optional) (default to undefined)
let limit: number; // (optional) (default to 20)
let cursor: string; //next_cursor from the previous page (optional) (default to undefined)

const { status, data } = await apiInstance.searchNewsletterDirectory(
    xDeviceId,
    view,
    searchText,
    countryCodes,
    categories,
    limit,
    cursor
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|
| **view** | [**&#39;RECOMMENDED&#39; | &#39;TRENDING&#39; | &#39;POPULAR&#39; | &#39;NEW&#39; | &#39;FEATURED&#39;**]**Array<&#39;RECOMMENDED&#39; &#124; &#39;TRENDING&#39; &#124; &#39;POPULAR&#39; &#124; &#39;NEW&#39; &#124; &#39;FEATURED&#39;>** |  | (optional) defaults to 'RECOMMENDED'|
| **searchText** | [**string**] |  | (optional) defaults to undefined|
| **countryCodes** | **Array&lt;string&gt;** | ISO 3166-1 alpha-2 codes, repeated or comma separated. Required when browsing a view. | (optional) defaults to undefined|
| **categories** | **Array<&#39;BUSINESS&#39; &#124; &#39;ENTERTAINMENT&#39; &#124; &#39;LIFESTYLE&#39; &#124; &#39;NEWS&#39; &#124; &#39;ORGANIZATIONS&#39; &#124; &#39;PEOPLE&#39; &#124; &#39;SPORTS&#39;>** |  | (optional) defaults to undefined|
| **limit** | [**number**] |  | (optional) defaults to 20|
| **cursor** | [**string**] | next_cursor from the previous page | (optional) defaults to undefined|


### Return type

**NewsletterDirectoryResponse**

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

# **subscribeNewsletterLiveUpdates**
> NewsletterLiveUpdatesResponse subscribeNewsletterLiveUpdates()

Subscribes the device to live counter updates of a channel, delivered as `newsletter.message` webhooks. WhatsApp grants the subscription for a short duration (90 seconds observed); GOWA renews it before it expires and after reconnects until it is unsubscribed. Subscriptions are kept in memory and do not survive a restart. 

### Example

```typescript
import {
    NewsletterApi,
    Configuration,
    FollowNewsletterRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let followNewsletterRequest: FollowNewsletterRequest; // (optional)

const { status, data } = await apiInstance.subscribeNewsletterLiveUpdates(
    xDeviceId,
    followNewsletterRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **followNewsletterRequest** | **FollowNewsletterRequest**|  | |
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**NewsletterLiveUpdatesResponse**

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

# **unfollowNewsletter**
> GenericResponse unfollowNewsletter()


### Example

```typescript
import {
    NewsletterApi,
    Configuration,
    UnfollowNewsletterRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)
let unfollowNewsletterRequest: UnfollowNewsletterRequest; // (optional)

const { status, data } = await apiInstance.unfollowNewsletter(
    xDeviceId,
    unfollowNewsletterRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **unfollowNewsletterRequest** | **UnfollowNewsletterRequest**|  | |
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

# **unsubscribeNewsletterLiveUpdates**
> GenericResponse unsubscribeNewsletterLiveUpdates()


### Example

```typescript
import {
    NewsletterApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let newsletterId: string; // (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as `device_id` query parameter.  (optional) (default to undefined)

const { status, data } = await apiInstance.unsubscribeNewsletterLiveUpdates(
    newsletterId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **newsletterId** | [**string**] |  | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. Can also be provided as &#x60;device_id&#x60; query parameter.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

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

