# GroupApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**addParticipantToGroup**](#addparticipanttogroup) | **POST** /group/participants | Adding more participants to group|
|[**approveGroupParticipantRequest**](#approvegroupparticipantrequest) | **POST** /group/participant-requests/approve | Approve participant request to join group|
|[**createGroup**](#creategroup) | **POST** /group | Create group and add participant|
|[**demoteParticipantToMember**](#demoteparticipanttomember) | **POST** /group/participants/demote | Demote participants to member|
|[**exportGroupParticipants**](#exportgroupparticipants) | **GET** /group/participants/export | Export all group participants as CSV|
|[**getGroupInfoFromLink**](#getgroupinfofromlink) | **GET** /group/info-from-link | Get group information from invitation link|
|[**getGroupParticipantRequests**](#getgroupparticipantrequests) | **GET** /group/participant-requests | List pending requests to join a group|
|[**getGroupParticipants**](#getgroupparticipants) | **GET** /group/participants | List group participants|
|[**groupInfo**](#groupinfo) | **GET** /group/info | Group Info|
|[**groupInviteLink**](#groupinvitelink) | **GET** /group/invite-link | Group Invite Link|
|[**joinGroupWithLink**](#joingroupwithlink) | **POST** /group/join-with-link | Join group with link|
|[**leaveGroup**](#leavegroup) | **POST** /group/leave | Leave group|
|[**promoteParticipantToAdmin**](#promoteparticipanttoadmin) | **POST** /group/participants/promote | Promote participants to admin|
|[**rejectGroupParticipantRequest**](#rejectgroupparticipantrequest) | **POST** /group/participant-requests/reject | Reject participant request to join group|
|[**removeParticipantFromGroup**](#removeparticipantfromgroup) | **POST** /group/participants/remove | Remove participants from group|
|[**setGroupAnnounce**](#setgroupannounce) | **POST** /group/announce | Set group announce mode|
|[**setGroupJoinApproval**](#setgroupjoinapproval) | **POST** /group/join-approval | Set group join approval|
|[**setGroupLocked**](#setgrouplocked) | **POST** /group/locked | Set group locked status|
|[**setGroupMemberAddMode**](#setgroupmemberaddmode) | **POST** /group/member-add-mode | Set group member add mode|
|[**setGroupName**](#setgroupname) | **POST** /group/name | Set group name|
|[**setGroupPhoto**](#setgroupphoto) | **POST** /group/photo | Set group photo|
|[**setGroupTopic**](#setgrouptopic) | **POST** /group/topic | Set group topic|

# **addParticipantToGroup**
> ManageParticipantResponse addParticipantToGroup()

Set `send_invite` to send a private invitation if WhatsApp refuses an add and supplies a valid invitation code for that participant. The add still reports an error. Check `add_request` for the separate invitation outcome. Invitations count toward send pacing. A refused invitation is reported in `invite_error` instead of HTTP 429. An `Idempotency-Key` deduplicates invitations per group and recipient. A retry runs the add again. 

### Example

```typescript
import {
    GroupApi,
    Configuration,
    ManageParticipantRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let idempotencyKey: string; //Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\'s `message_id` without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original `schedule_id` and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  (optional) (default to undefined)
let manageParticipantRequest: ManageParticipantRequest; // (optional)

const { status, data } = await apiInstance.addParticipantToGroup(
    xDeviceId,
    idempotencyKey,
    manageParticipantRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **manageParticipantRequest** | **ManageParticipantRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **idempotencyKey** | [**string**] | Omit this header or send it once. For compatibility, one empty value counts as omitted and identical nonempty values count as one key. Conflicting values or repeated empty headers return 400 INVALID_IDEMPOTENCY_KEY. Makes an immediate send safe to repeat. GOWA derives the WhatsApp message id from the key (1-255 printable ASCII characters) and the sending account, so a repeat with the same key returns the first send\&#39;s &#x60;message_id&#x60; without sending again. The id is not the key itself. Reusing a key for a send to a different recipient within the 24-hour memory window returns 409 IDEMPOTENCY_KEY_REUSED. Remembered in memory for 24 hours and, with chat storage on, in the message history. For scheduled sends, the key is scoped to the device slot. Repeating the key for the same recipient returns the original &#x60;schedule_id&#x60; and times while the schedule is retained, even after a restart or cancellation. Changing the recipient returns 409 IDEMPOTENCY_KEY_REUSED. Use a fresh key for each new schedule.  | (optional) defaults to undefined|


### Return type

**ManageParticipantResponse**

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
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **approveGroupParticipantRequest**
> GenericResponse approveGroupParticipantRequest()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    ApproveGroupParticipantRequestRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let approveGroupParticipantRequestRequest: ApproveGroupParticipantRequestRequest; // (optional)

const { status, data } = await apiInstance.approveGroupParticipantRequest(
    xDeviceId,
    approveGroupParticipantRequestRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **approveGroupParticipantRequestRequest** | **ApproveGroupParticipantRequestRequest**|  | |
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
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **createGroup**
> CreateGroupResponse createGroup()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    CreateGroupRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let createGroupRequest: CreateGroupRequest; // (optional)

const { status, data } = await apiInstance.createGroup(
    xDeviceId,
    createGroupRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **createGroupRequest** | **CreateGroupRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**CreateGroupResponse**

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
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **demoteParticipantToMember**
> ManageParticipantResponse demoteParticipantToMember()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    ManageParticipantRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let manageParticipantRequest: ManageParticipantRequest; // (optional)

const { status, data } = await apiInstance.demoteParticipantToMember(
    xDeviceId,
    manageParticipantRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **manageParticipantRequest** | **ManageParticipantRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**ManageParticipantResponse**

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
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **exportGroupParticipants**
> File exportGroupParticipants()

A single download contains the entire roster of the selected group, including groups with more than 100 members.

### Example

```typescript
import {
    GroupApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let groupId: string; //The group ID to export participants for (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.exportGroupParticipants(
    groupId,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **groupId** | [**string**] | The group ID to export participants for | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**File**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/csv, application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | CSV stream containing the participants list |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getGroupInfoFromLink**
> GroupInfoFromLinkResponse getGroupInfoFromLink()

Retrieve group information without joining the group using its invitation link

### Example

```typescript
import {
    GroupApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let link: string; //WhatsApp group invitation link (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.getGroupInfoFromLink(
    link,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **link** | [**string**] | WhatsApp group invitation link | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**GroupInfoFromLinkResponse**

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

# **getGroupParticipantRequests**
> GroupParticipantRequestListResponse getGroupParticipantRequests()

Read pending requests ordered by requester JID. All requests are returned unless `limit` is set.

### Example

```typescript
import {
    GroupApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let groupId: string; //The group ID to get participant requests for (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let limit: number; //Maximum number of matching items to return. Omit it or send 0 to return every item from `offset` onwards. (optional) (default to 0)
let offset: number; //Number of matching items to skip. (optional) (default to 0)

const { status, data } = await apiInstance.getGroupParticipantRequests(
    groupId,
    xDeviceId,
    limit,
    offset
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **groupId** | [**string**] | The group ID to get participant requests for | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **limit** | [**number**] | Maximum number of matching items to return. Omit it or send 0 to return every item from &#x60;offset&#x60; onwards. | (optional) defaults to 0|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|


### Return type

**GroupParticipantRequestListResponse**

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

# **getGroupParticipants**
> GroupParticipantsResponse getGroupParticipants()

Read members ordered by participant JID. All members are returned unless `limit` is set.

### Example

```typescript
import {
    GroupApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let groupId: string; //The group ID to fetch participants for (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let limit: number; //Maximum number of matching items to return. Omit it or send 0 to return every item from `offset` onwards. (optional) (default to 0)
let offset: number; //Number of matching items to skip. (optional) (default to 0)

const { status, data } = await apiInstance.getGroupParticipants(
    groupId,
    xDeviceId,
    limit,
    offset
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **groupId** | [**string**] | The group ID to fetch participants for | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **limit** | [**number**] | Maximum number of matching items to return. Omit it or send 0 to return every item from &#x60;offset&#x60; onwards. | (optional) defaults to 0|
| **offset** | [**number**] | Number of matching items to skip. | (optional) defaults to 0|


### Return type

**GroupParticipantsResponse**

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

# **groupInfo**
> GroupInfoResponse groupInfo()


### Example

```typescript
import {
    GroupApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let groupId: string; //WhatsApp Group ID (optional) (default to undefined)

const { status, data } = await apiInstance.groupInfo(
    xDeviceId,
    groupId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **groupId** | [**string**] | WhatsApp Group ID | (optional) defaults to undefined|


### Return type

**GroupInfoResponse**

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

# **groupInviteLink**
> GetGroupInviteLinkResponse groupInviteLink()


### Example

```typescript
import {
    GroupApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let groupId: string; //WhatsApp Group ID (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let reset: boolean; //Reset existing invite link (optional) (default to false)

const { status, data } = await apiInstance.groupInviteLink(
    groupId,
    xDeviceId,
    reset
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **groupId** | [**string**] | WhatsApp Group ID | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **reset** | [**boolean**] | Reset existing invite link | (optional) defaults to false|


### Return type

**GetGroupInviteLinkResponse**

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

# **joinGroupWithLink**
> GenericResponse joinGroupWithLink()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    JoinGroupWithLinkRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let joinGroupWithLinkRequest: JoinGroupWithLinkRequest; // (optional)

const { status, data } = await apiInstance.joinGroupWithLink(
    xDeviceId,
    joinGroupWithLinkRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **joinGroupWithLinkRequest** | **JoinGroupWithLinkRequest**|  | |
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

# **leaveGroup**
> GenericResponse leaveGroup()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    LeaveGroupRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let leaveGroupRequest: LeaveGroupRequest; // (optional)

const { status, data } = await apiInstance.leaveGroup(
    xDeviceId,
    leaveGroupRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **leaveGroupRequest** | **LeaveGroupRequest**|  | |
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

# **promoteParticipantToAdmin**
> ManageParticipantResponse promoteParticipantToAdmin()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    ManageParticipantRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let manageParticipantRequest: ManageParticipantRequest; // (optional)

const { status, data } = await apiInstance.promoteParticipantToAdmin(
    xDeviceId,
    manageParticipantRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **manageParticipantRequest** | **ManageParticipantRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**ManageParticipantResponse**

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
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **rejectGroupParticipantRequest**
> GenericResponse rejectGroupParticipantRequest()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    RejectGroupParticipantRequestRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let rejectGroupParticipantRequestRequest: RejectGroupParticipantRequestRequest; // (optional)

const { status, data } = await apiInstance.rejectGroupParticipantRequest(
    xDeviceId,
    rejectGroupParticipantRequestRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **rejectGroupParticipantRequestRequest** | **RejectGroupParticipantRequestRequest**|  | |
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
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **removeParticipantFromGroup**
> ManageParticipantResponse removeParticipantFromGroup()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    ManageParticipantRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let manageParticipantRequest: ManageParticipantRequest; // (optional)

const { status, data } = await apiInstance.removeParticipantFromGroup(
    xDeviceId,
    manageParticipantRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **manageParticipantRequest** | **ManageParticipantRequest**|  | |
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|


### Return type

**ManageParticipantResponse**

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
|**503** | A timeout, lost connection, rate limit or WhatsApp server error interrupted the phone number lookup. Retry with backoff. The operation stopped before dispatch. This can happen on sends, group participant changes, &#x60;/user/check&#x60; and &#x60;/user/lid&#x60;. A refused lookup returns 500.  |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setGroupAnnounce**
> GenericResponse setGroupAnnounce()

Enable/disable announce mode so only admins can send messages

### Example

```typescript
import {
    GroupApi,
    Configuration,
    SetGroupAnnounceRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let setGroupAnnounceRequest: SetGroupAnnounceRequest; // (optional)

const { status, data } = await apiInstance.setGroupAnnounce(
    xDeviceId,
    setGroupAnnounceRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **setGroupAnnounceRequest** | **SetGroupAnnounceRequest**|  | |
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

# **setGroupJoinApproval**
> GenericResponse setGroupJoinApproval(setGroupJoinApprovalRequest)

Require administrator approval for new members or turn it off. This setting does not act on pending requests.

### Example

```typescript
import {
    GroupApi,
    Configuration,
    SetGroupJoinApprovalRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let setGroupJoinApprovalRequest: SetGroupJoinApprovalRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.setGroupJoinApproval(
    setGroupJoinApprovalRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **setGroupJoinApprovalRequest** | **SetGroupJoinApprovalRequest**|  | |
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

# **setGroupLocked**
> GenericResponse setGroupLocked()

Lock/unlock group so only admins can modify group info

### Example

```typescript
import {
    GroupApi,
    Configuration,
    SetGroupLockedRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let setGroupLockedRequest: SetGroupLockedRequest; // (optional)

const { status, data } = await apiInstance.setGroupLocked(
    xDeviceId,
    setGroupLockedRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **setGroupLockedRequest** | **SetGroupLockedRequest**|  | |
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

# **setGroupMemberAddMode**
> GenericResponse setGroupMemberAddMode(setGroupMemberAddModeRequest)

Choose who can add members to this group. Requires group administrator permissions.

### Example

```typescript
import {
    GroupApi,
    Configuration,
    SetGroupMemberAddModeRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let setGroupMemberAddModeRequest: SetGroupMemberAddModeRequest; //
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)

const { status, data } = await apiInstance.setGroupMemberAddMode(
    setGroupMemberAddModeRequest,
    xDeviceId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **setGroupMemberAddModeRequest** | **SetGroupMemberAddModeRequest**|  | |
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

# **setGroupName**
> GenericResponse setGroupName()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    SetGroupNameRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let setGroupNameRequest: SetGroupNameRequest; // (optional)

const { status, data } = await apiInstance.setGroupName(
    xDeviceId,
    setGroupNameRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **setGroupNameRequest** | **SetGroupNameRequest**|  | |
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

# **setGroupPhoto**
> SetGroupPhotoResponse setGroupPhoto()

Upload `photo` to replace the group photo. Send only `group_id` to remove the current photo.

### Example

```typescript
import {
    GroupApi,
    Configuration
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let groupId: string; //The group ID (default to undefined)
let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let photo: File; //Group photo to upload (JPEG format recommended). Leave empty to remove photo. (optional) (default to undefined)

const { status, data } = await apiInstance.setGroupPhoto(
    groupId,
    xDeviceId,
    photo
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **groupId** | [**string**] | The group ID | defaults to undefined|
| **xDeviceId** | [**string**] | Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the &#x60;device_id&#x60; query parameter. Use &#x60;%20&#x60; for a space and &#x60;%2B&#x60; for a plus in both the header and query. A raw &#x60;+&#x60; in the header means a space on existing REST routes and a literal plus on &#x60;/send/blasts&#x60; and its subroutes. Query strings always interpret a raw &#x60;+&#x60; as a space.  | (optional) defaults to undefined|
| **photo** | [**File**] | Group photo to upload (JPEG format recommended). Leave empty to remove photo. | (optional) defaults to undefined|


### Return type

**SetGroupPhotoResponse**

### Authorization

[basicAuth](../README.md#basicAuth), [deviceBearer](../README.md#deviceBearer)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
|**200** | OK |  -  |
|**400** | Bad Request |  -  |
|**409** | The selected device is not ready for this request, usually because it is disconnected or not paired (DEVICE_NOT_READY). |  -  |
|**500** | Internal Server Error |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **setGroupTopic**
> GenericResponse setGroupTopic()

Set or remove group topic/description

### Example

```typescript
import {
    GroupApi,
    Configuration,
    SetGroupTopicRequest
} from '@aldinokemal2104/gowa-sdk-node';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let xDeviceId: string; //Device API keys select their slot automatically. Explicit selectors must resolve to that slot. For Basic Auth, specify a device when multiple devices are registered. The only registered device is the default. The header takes precedence over the `device_id` query parameter. Use `%20` for a space and `%2B` for a plus in both the header and query. A raw `+` in the header means a space on existing REST routes and a literal plus on `/send/blasts` and its subroutes. Query strings always interpret a raw `+` as a space.  (optional) (default to undefined)
let setGroupTopicRequest: SetGroupTopicRequest; // (optional)

const { status, data } = await apiInstance.setGroupTopic(
    xDeviceId,
    setGroupTopicRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **setGroupTopicRequest** | **SetGroupTopicRequest**|  | |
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

