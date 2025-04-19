# GroupApi

All URIs are relative to *http://localhost:3000*

|Method | HTTP request | Description|
|------------- | ------------- | -------------|
|[**addParticipantToGroup**](#addparticipanttogroup) | **POST** /group/participants | Adding more participants to group|
|[**approveGroupParticipantRequest**](#approvegroupparticipantrequest) | **POST** /group/participant-requests/approve | Approve participant request to join group|
|[**createGroup**](#creategroup) | **POST** /group | Create group and add participant|
|[**demoteParticipantToMember**](#demoteparticipanttomember) | **POST** /group/participants/demote | Demote participants to member|
|[**getGroupParticipantRequests**](#getgroupparticipantrequests) | **GET** /group/participant-requests | Get list of participant requests to join group|
|[**joinGroupWithLink**](#joingroupwithlink) | **POST** /group/join-with-link | Join group with link|
|[**leaveGroup**](#leavegroup) | **POST** /group/leave | Leave group|
|[**promoteParticipantToAdmin**](#promoteparticipanttoadmin) | **POST** /group/participants/promote | Promote participants to admin|
|[**rejectGroupParticipantRequest**](#rejectgroupparticipantrequest) | **POST** /group/participant-requests/reject | Reject participant request to join group|
|[**removeParticipantFromGroup**](#removeparticipantfromgroup) | **POST** /group/participants/remove | Remove participants from group|

# **addParticipantToGroup**
> ManageParticipantResponse addParticipantToGroup()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    ManageParticipantRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let manageParticipantRequest: ManageParticipantRequest; // (optional)

const { status, data } = await apiInstance.addParticipantToGroup(
    manageParticipantRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **manageParticipantRequest** | **ManageParticipantRequest**|  | |


### Return type

**ManageParticipantResponse**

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

# **approveGroupParticipantRequest**
> GenericResponse approveGroupParticipantRequest()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    ApproveGroupParticipantRequestRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let approveGroupParticipantRequestRequest: ApproveGroupParticipantRequestRequest; // (optional)

const { status, data } = await apiInstance.approveGroupParticipantRequest(
    approveGroupParticipantRequestRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **approveGroupParticipantRequestRequest** | **ApproveGroupParticipantRequestRequest**|  | |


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

# **createGroup**
> CreateGroupResponse createGroup()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    CreateGroupRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let createGroupRequest: CreateGroupRequest; // (optional)

const { status, data } = await apiInstance.createGroup(
    createGroupRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **createGroupRequest** | **CreateGroupRequest**|  | |


### Return type

**CreateGroupResponse**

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

# **demoteParticipantToMember**
> ManageParticipantResponse demoteParticipantToMember()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    ManageParticipantRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let manageParticipantRequest: ManageParticipantRequest; // (optional)

const { status, data } = await apiInstance.demoteParticipantToMember(
    manageParticipantRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **manageParticipantRequest** | **ManageParticipantRequest**|  | |


### Return type

**ManageParticipantResponse**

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

# **getGroupParticipantRequests**
> GroupParticipantRequestListResponse getGroupParticipantRequests()


### Example

```typescript
import {
    GroupApi,
    Configuration
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let groupId: string; //The group ID to get participant requests for (default to undefined)

const { status, data } = await apiInstance.getGroupParticipantRequests(
    groupId
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **groupId** | [**string**] | The group ID to get participant requests for | defaults to undefined|


### Return type

**GroupParticipantRequestListResponse**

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

# **joinGroupWithLink**
> GenericResponse joinGroupWithLink()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    JoinGroupWithLinkRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let joinGroupWithLinkRequest: JoinGroupWithLinkRequest; // (optional)

const { status, data } = await apiInstance.joinGroupWithLink(
    joinGroupWithLinkRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **joinGroupWithLinkRequest** | **JoinGroupWithLinkRequest**|  | |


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

# **leaveGroup**
> GenericResponse leaveGroup()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    LeaveGroupRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let leaveGroupRequest: LeaveGroupRequest; // (optional)

const { status, data } = await apiInstance.leaveGroup(
    leaveGroupRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **leaveGroupRequest** | **LeaveGroupRequest**|  | |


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

# **promoteParticipantToAdmin**
> ManageParticipantResponse promoteParticipantToAdmin()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    ManageParticipantRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let manageParticipantRequest: ManageParticipantRequest; // (optional)

const { status, data } = await apiInstance.promoteParticipantToAdmin(
    manageParticipantRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **manageParticipantRequest** | **ManageParticipantRequest**|  | |


### Return type

**ManageParticipantResponse**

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

# **rejectGroupParticipantRequest**
> GenericResponse rejectGroupParticipantRequest()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    RejectGroupParticipantRequestRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let rejectGroupParticipantRequestRequest: RejectGroupParticipantRequestRequest; // (optional)

const { status, data } = await apiInstance.rejectGroupParticipantRequest(
    rejectGroupParticipantRequestRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **rejectGroupParticipantRequestRequest** | **RejectGroupParticipantRequestRequest**|  | |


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

# **removeParticipantFromGroup**
> ManageParticipantResponse removeParticipantFromGroup()


### Example

```typescript
import {
    GroupApi,
    Configuration,
    ManageParticipantRequest
} from '@aldinokemal/sdk-node-whatsapp-web-multidevice';

const configuration = new Configuration();
const apiInstance = new GroupApi(configuration);

let manageParticipantRequest: ManageParticipantRequest; // (optional)

const { status, data } = await apiInstance.removeParticipantFromGroup(
    manageParticipantRequest
);
```

### Parameters

|Name | Type | Description  | Notes|
|------------- | ------------- | ------------- | -------------|
| **manageParticipantRequest** | **ManageParticipantRequest**|  | |


### Return type

**ManageParticipantResponse**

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

