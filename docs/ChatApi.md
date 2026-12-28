# ChatApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**archiveChat**](#archivechat) | **POST** /chat/{chat_jid}/archive | Archive or unarchive a chat|
|[**createLabel**](#createlabel) | **POST** /labels | Create a label|
|[**deleteChat**](#deletechat) | **POST** /chat/{chat_jid}/delete | Delete a chat|
|[**deleteLabel**](#deletelabel) | **DELETE** /labels/{label_id} | Delete a label|
|[**getChatMessages**](#getchatmessages) | **GET** /chat/{chat_jid}/messages | Get messages from a specific chat|
|[**labelChat**](#labelchat) | **POST** /chat/{chat_jid}/label | Add or remove a label on a chat|
|[**listChats**](#listchats) | **GET** /chats | Get list of chats|
|[**listLabels**](#listlabels) | **GET** /labels | List labels|
|[**markChatAsRead**](#markchatasread) | **POST** /chat/{chat_jid}/read | Mark a chat as read or unread|
|[**muteChat**](#mutechat) | **POST** /chat/{chat_jid}/mute | Mute or unmute a chat|
|[**pinChat**](#pinchat) | **POST** /chat/{chat_jid}/pin | Pin or unpin a chat|
|[**requestChatHistory**](#requestchathistory) | **POST** /chat/{chat_jid}/history | Request older chat history from the phone|
|[**setDisappearingTimer**](#setdisappearingtimer) | **POST** /chat/{chat_jid}/disappearing | Set disappearing messages timer|
|[**updateLabel**](#updatelabel) | **PATCH** /labels/{label_id} | Rename or recolor a label|

# **archiveChat**
> ArchiveChatResponse archiveChat()

Archive or unarchive a chat conversation. Archived chats are hidden from the main chat list.

### Example

```typescript
import {
    ChatApi,
    Configuration,
    ArchiveChatRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let chatJid: string; //Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let archiveChatRequest: ArchiveChatRequest; // (optional)

const { status, data } = await apiInstance.archiveChat(
    chatJid,
    xDeviceId,
    archiveChatRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **archiveChatRequest** | **ArchiveChatRequest**|  | |
| **chatJid** | [**string**] | Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**ArchiveChatResponse**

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
|**401** | Unauthorized |  -  |
|**404** | Chat Not Found |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createLabel**
> LabelResponse createLabel(createLabelRequest)

Creates a label after fetching newer label changes from WhatsApp. Its ID follows the highest label ID WhatsApp knows, deleted labels included. A label created on another device at the same moment can receive the same ID. Labels are a WhatsApp Business feature; WhatsApp may reject them on other accounts. 

### Example

```typescript
import {
    ChatApi,
    Configuration,
    CreateLabelRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let createLabelRequest: CreateLabelRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.createLabel(
    createLabelRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **createLabelRequest** | **CreateLabelRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**LabelResponse**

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

# **deleteChat**
> GenericResponse deleteChat()

Delete this chat for the selected account across linked devices. After WhatsApp accepts the request, GOWA removes local history through the last stored message. Downloaded files, call records and scheduled sends remain, as do the copies of sent messages that the session database keeps for resend requests. Other participants keep their copies.

### Example

```typescript
import {
    ChatApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let chatJid: string; //User, LID or group JID. Percent encoding is accepted. (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.deleteChat(
    chatJid,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **chatJid** | [**string**] | User, LID or group JID. Percent encoding is accepted. | defaults to undefined|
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

# **deleteLabel**
> GenericResponse deleteLabel()

Deletes the label in WhatsApp and removes it and its chat associations from the lists. Built-in lists such as UNREAD, and lists that WhatsApp marks as immutable, return 400.

### Example

```typescript
import {
    ChatApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let labelId: string; //Label ID from GET /labels. (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.deleteLabel(
    labelId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **labelId** | [**string**] | Label ID from GET /labels. | defaults to undefined|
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
|**404** | Label Not Found |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getChatMessages**
> ChatMessagesResponse getChatMessages()

Retrieve messages from a specific chat conversation with filtering options

### Example

```typescript
import {
    ChatApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let chatJid: string; //Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let limit: number; //Maximum number of matching items to return. (optional) (default to 25)
let offset: number; //Number of matching items to skip. (optional) (default to 0)
let startTime: string; //Filter messages from this timestamp (ISO 8601 format) (optional) (default to undefined)
let endTime: string; //Filter messages until this timestamp (ISO 8601 format) (optional) (default to undefined)
let mediaOnly: boolean; //Set to `true` to return only messages with media, excluding call logs. Omit this filter or set it to `false` to include all message types. (optional) (default to false)
let isFromMe: boolean; //Set to `true` for sent messages or `false` for received messages. Omit this filter to include both. The filters apply together, so `media_only=true&is_from_me=false` returns only received media messages. (optional) (default to undefined)
let search: string; //Search messages by content text (optional) (default to undefined)
let includeLabels: boolean; //Include label IDs in each chat or in chat_info. Off by default. Filtering by label_id does not enable this option. (optional) (default to undefined)

const { status, data } = await apiInstance.getChatMessages(
    chatJid,
    xDeviceId,
    limit,
    offset,
    startTime,
    endTime,
    mediaOnly,
    isFromMe,
    search,
    includeLabels
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **chatJid** | [**string**] | Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **limit** | [**number**] | Maximum number of matching items to return. | (optional) defaults to 25|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|
| **startTime** | [**string**] | Filter messages from this timestamp (ISO 8601 format) | (optional) defaults to undefined|
| **endTime** | [**string**] | Filter messages until this timestamp (ISO 8601 format) | (optional) defaults to undefined|
| **mediaOnly** | [**boolean**] | Set to &#x60;true&#x60; to return only messages with media, excluding call logs. Omit this filter or set it to &#x60;false&#x60; to include all message types. | (optional) defaults to false|
| **isFromMe** | [**boolean**] | Set to &#x60;true&#x60; for sent messages or &#x60;false&#x60; for received messages. Omit this filter to include both. The filters apply together, so &#x60;media_only&#x3D;true&amp;is_from_me&#x3D;false&#x60; returns only received media messages. | (optional) defaults to undefined|
| **search** | [**string**] | Search messages by content text | (optional) defaults to undefined|
| **includeLabels** | [**boolean**] | Include label IDs in each chat or in chat_info. Off by default. Filtering by label_id does not enable this option. | (optional) defaults to undefined|


### Return type

**ChatMessagesResponse**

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
|**401** | Unauthorized |  -  |
|**404** | Chat Not Found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **labelChat**
> LabelChatResponse labelChat(labelChatRequest)

Adds a label to a chat or removes it through an app state update, so the change reaches the phone and the other linked devices. Removal clears both the phone number and LID form of the chat, since the phone may have labeled either one. The label must be in GET /labels with type NONE, CUSTOM or PREDEFINED; built-in lists such as UNREAD return 400. 

### Example

```typescript
import {
    ChatApi,
    Configuration,
    LabelChatRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let chatJid: string; //Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. (default to undefined)
let labelChatRequest: LabelChatRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.labelChat(
    chatJid,
    labelChatRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **labelChatRequest** | **LabelChatRequest**|  | |
| **chatJid** | [**string**] | Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**LabelChatResponse**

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
|**404** | Label Not Found |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listChats**
> ChatListResponse listChats()

Retrieve a list of chat conversations with their basic information

### Example

```typescript
import {
    ChatApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let limit: number; //Maximum number of matching items to return. (optional) (default to 25)
let offset: number; //Number of matching items to skip. (optional) (default to 0)
let search: string; //Search chats by name (optional) (default to undefined)
let hasMedia: boolean; //Filter chats that contain media messages (optional) (default to false)
let archived: boolean; //Filter by archived status. true = archived only, false = non-archived only. Omit to return all chats. (optional) (default to undefined)
let labelId: string; //Only chats carrying this label (see GET /labels). Only chats already in chat storage are listed. (optional) (default to undefined)
let includeLabels: boolean; //Include label IDs in each chat or in chat_info. Off by default. Filtering by label_id does not enable this option. (optional) (default to undefined)

const { status, data } = await apiInstance.listChats(
    xDeviceId,
    limit,
    offset,
    search,
    hasMedia,
    archived,
    labelId,
    includeLabels
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **limit** | [**number**] | Maximum number of matching items to return. | (optional) defaults to 25|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|
| **search** | [**string**] | Search chats by name | (optional) defaults to undefined|
| **hasMedia** | [**boolean**] | Filter chats that contain media messages | (optional) defaults to false|
| **archived** | [**boolean**] | Filter by archived status. true &#x3D; archived only, false &#x3D; non-archived only. Omit to return all chats. | (optional) defaults to undefined|
| **labelId** | [**string**] | Only chats carrying this label (see GET /labels). Only chats already in chat storage are listed. | (optional) defaults to undefined|
| **includeLabels** | [**boolean**] | Include label IDs in each chat or in chat_info. Off by default. Filtering by label_id does not enable this option. | (optional) defaults to undefined|


### Return type

**ChatListResponse**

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
|**500** | Internal Server Error |  -  |
|**401** | Unauthorized |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **listLabels**
> LabelListResponse listLabels()

Lists the account\'s labels from local storage. GOWA reads them from WhatsApp once after each start and after full app state syncs, and keeps them current from label events. WhatsApp keeps its chat lists (Unread, Favorites, Groups, ...) in the same place, so they are listed too; `type` tells them apart. 

### Example

```typescript
import {
    ChatApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let limit: number; //Maximum number of matching items to return. Omit it or send 0 to return every item from `offset` onwards. (optional) (default to 0)
let offset: number; //Number of matching items to skip. (optional) (default to 0)

const { status, data } = await apiInstance.listLabels(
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

**LabelListResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Invalid pagination parameters |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **markChatAsRead**
> MarkChatAsReadResponse markChatAsRead(markChatAsReadRequest)

Set the chat-level read flag, like \"Mark as unread\" and \"Mark as read\" in WhatsApp. The change is sent as an app state update, so it reaches the phone and the other linked devices. No read receipts are sent; use /message/{message_id}/read for that.

### Example

```typescript
import {
    ChatApi,
    Configuration,
    MarkChatAsReadRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let chatJid: string; //Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. (default to undefined)
let markChatAsReadRequest: MarkChatAsReadRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.markChatAsRead(
    chatJid,
    markChatAsReadRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **markChatAsReadRequest** | **MarkChatAsReadRequest**|  | |
| **chatJid** | [**string**] | Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**MarkChatAsReadResponse**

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
|**401** | Unauthorized |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **muteChat**
> MuteChatResponse muteChat(muteChatRequest)

Mute a chat for 8 hours, 1 week or always, or unmute it. The change is sent as an app state update, so it reaches the phone and the other linked devices.

### Example

```typescript
import {
    ChatApi,
    Configuration,
    MuteChatRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let chatJid: string; //Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. (default to undefined)
let muteChatRequest: MuteChatRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.muteChat(
    chatJid,
    muteChatRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **muteChatRequest** | **MuteChatRequest**|  | |
| **chatJid** | [**string**] | Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**MuteChatResponse**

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
|**401** | Unauthorized |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **pinChat**
> PinChatResponse pinChat()

Pin or unpin a chat conversation to the top of the chat list

### Example

```typescript
import {
    ChatApi,
    Configuration,
    PinChatRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let chatJid: string; //Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let pinChatRequest: PinChatRequest; // (optional)

const { status, data } = await apiInstance.pinChat(
    chatJid,
    xDeviceId,
    pinChatRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **pinChatRequest** | **PinChatRequest**|  | |
| **chatJid** | [**string**] | Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**PinChatResponse**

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
|**401** | Unauthorized |  -  |
|**404** | Chat Not Found |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **requestChatHistory**
> RequestChatHistoryResponse requestChatHistory()

Asks the phone for older messages of a chat on demand (what WhatsApp Web does when you scroll up / \"load older messages\"). The request is anchored at the oldest message currently stored by GOWA for that chat, so the chat must already have at least one stored message. The phone answers asynchronously with a history sync event that gets persisted into chat storage; this endpoint only confirms the request was sent, it does not return the older messages directly.

### Example

```typescript
import {
    ChatApi,
    Configuration,
    RequestChatHistoryRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let chatJid: string; //Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let requestChatHistoryRequest: RequestChatHistoryRequest; // (optional)

const { status, data } = await apiInstance.requestChatHistory(
    chatJid,
    xDeviceId,
    requestChatHistoryRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **requestChatHistoryRequest** | **RequestChatHistoryRequest**|  | |
| **chatJid** | [**string**] | Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**RequestChatHistoryResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request (e.g. missing chat_jid, count out of range, or chat has no stored messages to anchor on) |  -  |
|**401** | Unauthorized |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setDisappearingTimer**
> SetDisappearingTimerResponse setDisappearingTimer()

Set or disable disappearing messages for a chat. Valid timer values are 0 (off), 86400 (24h), 604800 (7d), 7776000 (90d).

### Example

```typescript
import {
    ChatApi,
    Configuration,
    SetDisappearingTimerRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let chatJid: string; //Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let setDisappearingTimerRequest: SetDisappearingTimerRequest; // (optional)

const { status, data } = await apiInstance.setDisappearingTimer(
    chatJid,
    xDeviceId,
    setDisappearingTimerRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **setDisappearingTimerRequest** | **SetDisappearingTimerRequest**|  | |
| **chatJid** | [**string**] | Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**SetDisappearingTimerResponse**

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

# **updateLabel**
> LabelResponse updateLabel(updateLabelRequest)

Changes the fields that are sent and keeps the label\'s other WhatsApp settings. Built-in lists such as UNREAD, and lists that WhatsApp marks as immutable, return 400.

### Example

```typescript
import {
    ChatApi,
    Configuration,
    UpdateLabelRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let labelId: string; //Label ID from GET /labels. (default to undefined)
let updateLabelRequest: UpdateLabelRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.updateLabel(
    labelId,
    updateLabelRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **updateLabelRequest** | **UpdateLabelRequest**|  | |
| **labelId** | [**string**] | Label ID from GET /labels. | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**LabelResponse**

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
|**404** | Label Not Found |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

