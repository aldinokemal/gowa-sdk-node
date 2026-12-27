# NewsletterApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**createNewsletter**](#createnewsletter) | **POST** /newsletter/create | Create newsletter|
|[**downloadNewsletterMessageMedia**](#downloadnewslettermessagemedia) | **GET** /newsletter/messages/{server_id}/download | Download media from a newsletter message|
|[**followNewsletter**](#follownewsletter) | **POST** /newsletter/follow | Follow newsletter|
|[**getNewsletterInfo**](#getnewsletterinfo) | **GET** /newsletter/info | Get newsletter (channel) metadata|
|[**getNewsletterMessageUpdates**](#getnewslettermessageupdates) | **GET** /newsletter/message-updates | Get newsletter message counters|
|[**getNewsletterMessages**](#getnewslettermessages) | **GET** /newsletter/messages | Get latest newsletter (channel) messages|
|[**listNewsletterLiveUpdates**](#listnewsletterliveupdates) | **GET** /newsletter/live-updates | List newsletter live-update subscriptions|
|[**muteNewsletter**](#mutenewsletter) | **POST** /newsletter/mute | Mute newsletter|
|[**searchNewsletterDirectory**](#searchnewsletterdirectory) | **GET** /newsletter/directory | Browse or search the public channel directory|
|[**subscribeNewsletterLiveUpdates**](#subscribenewsletterliveupdates) | **POST** /newsletter/live-updates | Subscribe to newsletter live updates|
|[**unfollowNewsletter**](#unfollownewsletter) | **POST** /newsletter/unfollow | Unfollow newsletter|
|[**unmuteNewsletter**](#unmutenewsletter) | **POST** /newsletter/unmute | Unmute newsletter|
|[**unsubscribeNewsletterLiveUpdates**](#unsubscribenewsletterliveupdates) | **DELETE** /newsletter/live-updates | Stop renewing newsletter live updates|

# **createNewsletter**
> NewsletterInfoResponse createNewsletter(createNewsletterRequest)

Create a channel owned by the selected account. The name cannot be blank. If WhatsApp requires acceptance of the channel terms, accept them in the WhatsApp app first. 

### Example

```typescript
import {
    NewsletterApi,
    Configuration,
    CreateNewsletterRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let createNewsletterRequest: CreateNewsletterRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.createNewsletter(
    createNewsletterRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **createNewsletterRequest** | **CreateNewsletterRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**NewsletterInfoResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | The new channel. Use results.id as newsletter_id for subsequent requests. |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **downloadNewsletterMessageMedia**
> NewsletterMediaDownloadResponse downloadNewsletterMessageMedia()

Fetches one newsletter message directly from WhatsApp by server ID, saves its media to the configured local or S3 storage, and returns the saved file metadata and download URL. Supported media types are images, videos, video notes, audio, documents, and stickers. 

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
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**NewsletterMediaDownloadResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | Media downloaded successfully |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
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

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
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

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **newsletterId** | [**string**] |  | (optional) defaults to undefined|
| **invite** | [**string**] | Channel invite link (https://whatsapp.com/channel/...) or just the code | (optional) defaults to undefined|


### Return type

**NewsletterInfoResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getNewsletterMessageUpdates**
> NewsletterMessageUpdatesResponse getNewsletterMessageUpdates()

Returns only the counters (forwards and reactions per emoji) of the messages after `after`, without message content. Cheaper than re-fetching messages to refresh engagement. Does not require following. Pass `next_after` to `after` and keep `since` unchanged across pages. Continue until an empty page. 

### Example

```typescript
import {
    NewsletterApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let newsletterId: string; // (default to undefined)
let after: number; //Exclusive lower bound on message server ID. Start with a known positive server ID. (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let count: number; // (optional) (default to 25)
let since: number; //Unix timestamp in seconds for the update filter. Keep this value fixed during traversal. (optional) (default to undefined)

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
| **after** | [**number**] | Exclusive lower bound on message server ID. Start with a known positive server ID. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **count** | [**number**] |  | (optional) defaults to 25|
| **since** | [**number**] | Unix timestamp in seconds for the update filter. Keep this value fixed during traversal. | (optional) defaults to undefined|


### Return type

**NewsletterMessageUpdatesResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getNewsletterMessages**
> NewsletterMessagesResponse getNewsletterMessages()

Fetches the latest messages posted in a newsletter (channel) directly from WhatsApp servers. Following the channel is not required. The server keeps roughly the last 30 days of posts; `views_count` is only reported to channel admins and is 0 otherwise. For older messages, use `next_before` as the next request\'s `before`. Continue after a short page. An empty page ends the traversal. 

### Example

```typescript
import {
    NewsletterApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let newsletterId: string; // (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let count: number; //Maximum number of messages in one page. (optional) (default to 25)
let before: number; //Exclusive upper bound on message server ID. Omit on the first page. (optional) (default to undefined)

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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **count** | [**number**] | Maximum number of messages in one page. | (optional) defaults to 25|
| **before** | [**number**] | Exclusive upper bound on message server ID. Omit on the first page. | (optional) defaults to undefined|


### Return type

**NewsletterMessagesResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listNewsletterLiveUpdates**
> NewsletterLiveUpdatesListResponse listNewsletterLiveUpdates()

Returns subscriptions registered for renewal on the selected device, ordered by channel JID. A subscription remains listed while renewal is retried, even if its previous grant has expired. The total counts these registrations. 

### Example

```typescript
import {
    NewsletterApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let limit: number; //Maximum number of matching items to return. Omit it or send 0 to return every item from `offset` onwards. (optional) (default to 0)
let offset: number; //Number of matching items to skip. (optional) (default to 0)

const { status, data } = await apiInstance.listNewsletterLiveUpdates(
    xDeviceId,
    limit,
    offset
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **limit** | [**number**] | Maximum number of matching items to return. Omit it or send 0 to return every item from &#x60;offset&#x60; onwards. | (optional) defaults to 0|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|


### Return type

**NewsletterLiveUpdatesListResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **muteNewsletter**
> GenericResponse muteNewsletter(followNewsletterRequest)

Mute notifications from a followed or owned channel.

### Example

```typescript
import {
    NewsletterApi,
    Configuration,
    FollowNewsletterRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let followNewsletterRequest: FollowNewsletterRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.muteNewsletter(
    followNewsletterRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **followNewsletterRequest** | **FollowNewsletterRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **searchNewsletterDirectory**
> NewsletterDirectoryResponse searchNewsletterDirectory()

Mirrors the \"Find channels\" screen of the official clients. Without `search_text` it browses a `view` and requires at least one country code; with `search_text` it searches channels by name (country codes are not supported by the search). While `has_more` is true, pass the opaque `next_cursor` back unchanged as `cursor`, preserving the device and all filters. Stop when `has_more` is false. Uses undocumented WhatsApp queries captured from WhatsApp Web, which may change without notice. 

### Example

```typescript
import {
    NewsletterApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let view: 'RECOMMENDED' | 'TRENDING' | 'POPULAR' | 'NEW' | 'FEATURED'; // (optional) (default to 'RECOMMENDED')
let searchText: string; // (optional) (default to undefined)
let countryCodes: Array<string>; //ISO 3166-1 alpha-2 codes, repeated or comma separated. Required when browsing a view. (optional) (default to undefined)
let categories: Array<'BUSINESS' | 'ENTERTAINMENT' | 'LIFESTYLE' | 'NEWS' | 'ORGANIZATIONS' | 'PEOPLE' | 'SPORTS'>; // (optional) (default to undefined)
let limit: number; // (optional) (default to 25)
let cursor: string; //Opaque next_cursor from the previous page, URL-encoded as a query value. (optional) (default to undefined)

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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **view** | [**&#39;RECOMMENDED&#39; | &#39;TRENDING&#39; | &#39;POPULAR&#39; | &#39;NEW&#39; | &#39;FEATURED&#39;**]**Array<&#39;RECOMMENDED&#39; &#124; &#39;TRENDING&#39; &#124; &#39;POPULAR&#39; &#124; &#39;NEW&#39; &#124; &#39;FEATURED&#39;>** |  | (optional) defaults to 'RECOMMENDED'|
| **searchText** | [**string**] |  | (optional) defaults to undefined|
| **countryCodes** | **Array&lt;string&gt;** | ISO 3166-1 alpha-2 codes, repeated or comma separated. Required when browsing a view. | (optional) defaults to undefined|
| **categories** | **Array<&#39;BUSINESS&#39; &#124; &#39;ENTERTAINMENT&#39; &#124; &#39;LIFESTYLE&#39; &#124; &#39;NEWS&#39; &#124; &#39;ORGANIZATIONS&#39; &#124; &#39;PEOPLE&#39; &#124; &#39;SPORTS&#39;>** |  | (optional) defaults to undefined|
| **limit** | [**number**] |  | (optional) defaults to 25|
| **cursor** | [**string**] | Opaque next_cursor from the previous page, URL-encoded as a query value. | (optional) defaults to undefined|


### Return type

**NewsletterDirectoryResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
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

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**NewsletterLiveUpdatesResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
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

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **unmuteNewsletter**
> GenericResponse unmuteNewsletter(followNewsletterRequest)

Turn notifications from a followed or owned channel back on.

### Example

```typescript
import {
    NewsletterApi,
    Configuration,
    FollowNewsletterRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new NewsletterApi(configuration);

let followNewsletterRequest: FollowNewsletterRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.unmuteNewsletter(
    followNewsletterRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **followNewsletterRequest** | **FollowNewsletterRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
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
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.unsubscribeNewsletterLiveUpdates(
    newsletterId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **newsletterId** | [**string**] |  | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**GenericResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

