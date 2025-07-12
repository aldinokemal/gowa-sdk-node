# ChatApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**getChatMessages**](#getchatmessages) | **GET** /chat/{chat_jid}/messages | Get messages from a specific chat|
|[**labelChat**](#labelchat) | **POST** /chat/{chat_jid}/label | Label or unlabel a chat|
|[**listChats**](#listchats) | **GET** /chats | Get list of chats|
|[**pinChat**](#pinchat) | **POST** /chat/{chat_jid}/pin | Pin or unpin a chat|

# **getChatMessages**
> ChatMessagesResponse getChatMessages()

Retrieve messages from a specific chat conversation with filtering options

### Example

```typescript
import {
    ChatApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let chatJid: string; //Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group) (default to undefined)
let limit: number; //Maximum number of messages to return (optional) (default to 50)
let offset: number; //Number of messages to skip (for pagination) (optional) (default to 0)
let startTime: string; //Filter messages from this timestamp (ISO 8601 format) (optional) (default to undefined)
let endTime: string; //Filter messages until this timestamp (ISO 8601 format) (optional) (default to undefined)
let mediaOnly: boolean; //Only return messages with media content (optional) (default to false)
let isFromMe: boolean; //Filter messages by sender (true for messages sent by you, false for received messages). When both media_only=true and isFromMe=false are provided, media_only takes precedence and will return all media messages regardless of sender. (optional) (default to undefined)
let search: string; //Search messages by content text (optional) (default to undefined)

const { status, data } = await apiInstance.getChatMessages(
    chatJid,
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
| **chatJid** | [**string**] | Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group) | defaults to undefined|
| **limit** | [**number**] | Maximum number of messages to return | (optional) defaults to 50|
| **offset** | [**number**] | Number of messages to skip (for pagination) | (optional) defaults to 0|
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

# **labelChat**
> LabelChatResponse labelChat()

Apply or remove a label from a chat conversation

### Example

```typescript
import {
    ChatApi,
    Configuration,
    LabelChatRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let chatJid: string; //Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group) (default to undefined)
let labelChatRequest: LabelChatRequest; // (optional)

const { status, data } = await apiInstance.labelChat(
    chatJid,
    labelChatRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **labelChatRequest** | **LabelChatRequest**|  | |
| **chatJid** | [**string**] | Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group) | defaults to undefined|


### Return type

**LabelChatResponse**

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

# **listChats**
> ChatListResponse listChats()

Retrieve a list of chat conversations with their basic information

### Example

```typescript
import {
    ChatApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let limit: number; //Maximum number of chats to return (optional) (default to 25)
let offset: number; //Number of chats to skip (for pagination) (optional) (default to 0)
let search: string; //Search chats by name (optional) (default to undefined)
let hasMedia: boolean; //Filter chats that contain media messages (optional) (default to false)

const { status, data } = await apiInstance.listChats(
    limit,
    offset,
    search,
    hasMedia
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **limit** | [**number**] | Maximum number of chats to return | (optional) defaults to 25|
| **offset** | [**number**] | Number of chats to skip (for pagination) | (optional) defaults to 0|
| **search** | [**string**] | Search chats by name | (optional) defaults to undefined|
| **hasMedia** | [**boolean**] | Filter chats that contain media messages | (optional) defaults to false|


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

# **pinChat**
> PinChatResponse pinChat()

Pin or unpin a chat conversation to the top of the chat list

### Example

```typescript
import {
    ChatApi,
    Configuration,
    PinChatRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new ChatApi(configuration);

let chatJid: string; //Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group) (default to undefined)
let pinChatRequest: PinChatRequest; // (optional)

const { status, data } = await apiInstance.pinChat(
    chatJid,
    pinChatRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **pinChatRequest** | **PinChatRequest**|  | |
| **chatJid** | [**string**] | Chat JID (e.g., phone@s.whatsapp.net for individual or groupid@g.us for group) | defaults to undefined|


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

