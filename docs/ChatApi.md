# ChatApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**archiveChat**](#archivechat) | **POST** /chat/{chat_jid}/archive | Archive or unarchive a chat|
|[**deleteChat**](#deletechat) | **POST** /chat/{chat_jid}/delete | Delete a chat|
|[**getChatMessages**](#getchatmessages) | **GET** /chat/{chat_jid}/messages | Get messages from a specific chat|
|[**listChats**](#listchats) | **GET** /chats | Get list of chats|
|[**markChatAsRead**](#markchatasread) | **POST** /chat/{chat_jid}/read | Mark a chat as read or unread|
|[**pinChat**](#pinchat) | **POST** /chat/{chat_jid}/pin | Pin or unpin a chat|
|[**requestChatHistory**](#requestchathistory) | **POST** /chat/{chat_jid}/history | Request older chat history from the phone|
|[**setDisappearingTimer**](#setdisappearingtimer) | **POST** /chat/{chat_jid}/disappearing | Set disappearing messages timer|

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
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**ArchiveChatResponse**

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
|**401** | Unauthorized |  -  |
|**404** | Chat Not Found |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteChat**
> GenericResponse deleteChat()

Delete this chat for the selected account across linked devices. After WhatsApp accepts the request, GOWA removes local history through the last stored message. Downloaded files, call records and scheduled sends remain. Other participants keep their copies.

### Example

```typescript
import {
    ChatApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let chatJid: string; //User, LID or group JID. Percent encoding is accepted. (default to undefined)
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.deleteChat(
    chatJid,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **chatJid** | [**string**] | User, LID or group JID. Percent encoding is accepted. | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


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
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let limit: number; //Maximum number of matching items to return. (optional) (default to 25)
let offset: number; //Number of matching items to skip. (optional) (default to 0)
let startTime: string; //Filter messages from this timestamp (ISO 8601 format) (optional) (default to undefined)
let endTime: string; //Filter messages until this timestamp (ISO 8601 format) (optional) (default to undefined)
let mediaOnly: boolean; //Only return messages with media content (optional) (default to false)
let isFromMe: boolean; //Filter messages by sender (true for messages sent by you, false for received messages). When both media_only=true and isFromMe=false are provided, media_only takes precedence and will return all media messages regardless of sender. (optional) (default to undefined)
let search: string; //Search messages by content text (optional) (default to undefined)

const { status, data } = await apiInstance.getChatMessages(
    chatJid,
    xDeviceId,
    limit,
    offset,
    startTime,
    endTime,
    mediaOnly,
    isFromMe,
    search
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **chatJid** | [**string**] | Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group). Percent-encoded values (e.g., groupid%40g.us) are accepted. | defaults to undefined|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **limit** | [**number**] | Maximum number of matching items to return. | (optional) defaults to 25|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|
| **startTime** | [**string**] | Filter messages from this timestamp (ISO 8601 format) | (optional) defaults to undefined|
| **endTime** | [**string**] | Filter messages until this timestamp (ISO 8601 format) | (optional) defaults to undefined|
| **mediaOnly** | [**boolean**] | Only return messages with media content | (optional) defaults to false|
| **isFromMe** | [**boolean**] | Filter messages by sender (true for messages sent by you, false for received messages). When both media_only&#x3D;true and isFromMe&#x3D;false are provided, media_only takes precedence and will return all media messages regardless of sender. | (optional) defaults to undefined|
| **search** | [**string**] | Search messages by content text | (optional) defaults to undefined|


### Return type

**ChatMessagesResponse**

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
|**401** | Unauthorized |  -  |
|**404** | Chat Not Found |  -  |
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

let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let limit: number; //Maximum number of matching items to return. (optional) (default to 25)
let offset: number; //Number of matching items to skip. (optional) (default to 0)
let search: string; //Search chats by name (optional) (default to undefined)
let hasMedia: boolean; //Filter chats that contain media messages (optional) (default to false)
let archived: boolean; //Filter by archived status. true = archived only, false = non-archived only. Omit to return all chats. (optional) (default to undefined)

const { status, data } = await apiInstance.listChats(
    xDeviceId,
    limit,
    offset,
    search,
    hasMedia,
    archived
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **limit** | [**number**] | Maximum number of matching items to return. | (optional) defaults to 25|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|
| **search** | [**string**] | Search chats by name | (optional) defaults to undefined|
| **hasMedia** | [**boolean**] | Filter chats that contain media messages | (optional) defaults to false|
| **archived** | [**boolean**] | Filter by archived status. true &#x3D; archived only, false &#x3D; non-archived only. Omit to return all chats. | (optional) defaults to undefined|


### Return type

**ChatListResponse**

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
|**401** | Unauthorized |  -  |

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
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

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
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**MarkChatAsReadResponse**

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
|**401** | Unauthorized |  -  |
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
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**PinChatResponse**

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
|**401** | Unauthorized |  -  |
|**404** | Chat Not Found |  -  |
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
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**RequestChatHistoryResponse**

### Authorization

[basicAuth](../README.md#basicAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request (e.g. missing chat_jid, count out of range, or chat has no stored messages to anchor on) |  -  |
|**401** | Unauthorized |  -  |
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
let xDeviceId: string; //Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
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
| **xDeviceId** | [**string**] | Device identifier for multi-device support. Required when multiple devices are registered. If only one device is registered, it will be used as the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**SetDisappearingTimerResponse**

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

