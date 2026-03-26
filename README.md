## @aldinokemal/sdk-node-whatsapp-web-multidevice@8.3.0

This generator creates TypeScript/JavaScript client that utilizes [axios](https://github.com/axios/axios). The generated Node module can be used in the following environments:

Environment
* Node.js
* Webpack
* Browserify

Language level
* ES5 - you must have a Promises/A+ library installed
* ES6

Module system
* CommonJS
* ES6 module system

It can be used in both TypeScript and JavaScript. In TypeScript, the definition will be automatically resolved via `package.json`. ([Reference](https://www.typescriptlang.org/docs/handbook/declaration-files/consumption.html))

### Building

To build and compile the typescript sources to javascript use:
```
npm install
npm run build
```

### Publishing

First build the package then run `npm publish`

### Consuming

navigate to the folder of your consuming project and run one of the following commands.

_published:_

```
npm install @aldinokemal/sdk-node-whatsapp-web-multidevice@8.3.0 --save
```

_unPublished (not recommended):_

```
npm install PATH_TO_GENERATED_PACKAGE --save
```

### Documentation for API Endpoints

All URIs are relative to *http://localhost:3000*

Class | Method | HTTP request | Description
------------ | ------------- | ------------- | -------------
*AppApi* | [**appDevices**](docs/AppApi.md#appdevices) | **GET** /app/devices | Get list connected devices
*AppApi* | [**appLogin**](docs/AppApi.md#applogin) | **GET** /app/login | Login to whatsapp server
*AppApi* | [**appLoginWithCode**](docs/AppApi.md#apploginwithcode) | **GET** /app/login-with-code | Login with pairing code
*AppApi* | [**appLogout**](docs/AppApi.md#applogout) | **GET** /app/logout | Remove database and logout
*AppApi* | [**appReconnect**](docs/AppApi.md#appreconnect) | **GET** /app/reconnect | Reconnecting to whatsapp server
*AppApi* | [**appStatus**](docs/AppApi.md#appstatus) | **GET** /app/status | Get connection status
*ChatApi* | [**archiveChat**](docs/ChatApi.md#archivechat) | **POST** /chat/{chat_jid}/archive | Archive or unarchive a chat
*ChatApi* | [**getChatMessages**](docs/ChatApi.md#getchatmessages) | **GET** /chat/{chat_jid}/messages | Get messages from a specific chat
*ChatApi* | [**labelChat**](docs/ChatApi.md#labelchat) | **POST** /chat/{chat_jid}/label | Label or unlabel a chat
*ChatApi* | [**listChats**](docs/ChatApi.md#listchats) | **GET** /chats | Get list of chats
*ChatApi* | [**pinChat**](docs/ChatApi.md#pinchat) | **POST** /chat/{chat_jid}/pin | Pin or unpin a chat
*ChatApi* | [**setDisappearingTimer**](docs/ChatApi.md#setdisappearingtimer) | **POST** /chat/{chat_jid}/disappearing | Set disappearing messages timer
*ChatwootApi* | [**chatwootSyncHistory**](docs/ChatwootApi.md#chatwootsynchistory) | **POST** /chatwoot/sync | Sync message history to Chatwoot
*ChatwootApi* | [**chatwootSyncStatus**](docs/ChatwootApi.md#chatwootsyncstatus) | **GET** /chatwoot/sync/status | Get Chatwoot sync progress
*ChatwootApi* | [**chatwootWebhook**](docs/ChatwootApi.md#chatwootwebhook) | **POST** /chatwoot/webhook | Chatwoot webhook endpoint
*DeviceApi* | [**addDevice**](docs/DeviceApi.md#adddevice) | **POST** /devices | Add a new device
*DeviceApi* | [**getDevice**](docs/DeviceApi.md#getdevice) | **GET** /devices/{device_id} | Get device info
*DeviceApi* | [**getDeviceStatus**](docs/DeviceApi.md#getdevicestatus) | **GET** /devices/{device_id}/status | Get device connection status
*DeviceApi* | [**listDevices**](docs/DeviceApi.md#listdevices) | **GET** /devices | List all devices
*DeviceApi* | [**loginDevice**](docs/DeviceApi.md#logindevice) | **GET** /devices/{device_id}/login | Login device with QR code
*DeviceApi* | [**loginDeviceWithCode**](docs/DeviceApi.md#logindevicewithcode) | **POST** /devices/{device_id}/login/code | Login device with pairing code
*DeviceApi* | [**logoutDevice**](docs/DeviceApi.md#logoutdevice) | **POST** /devices/{device_id}/logout | Logout device
*DeviceApi* | [**reconnectDevice**](docs/DeviceApi.md#reconnectdevice) | **POST** /devices/{device_id}/reconnect | Reconnect device
*DeviceApi* | [**removeDevice**](docs/DeviceApi.md#removedevice) | **DELETE** /devices/{device_id} | Remove a device
*GroupApi* | [**addParticipantToGroup**](docs/GroupApi.md#addparticipanttogroup) | **POST** /group/participants | Adding more participants to group
*GroupApi* | [**approveGroupParticipantRequest**](docs/GroupApi.md#approvegroupparticipantrequest) | **POST** /group/participant-requests/approve | Approve participant request to join group
*GroupApi* | [**createGroup**](docs/GroupApi.md#creategroup) | **POST** /group | Create group and add participant
*GroupApi* | [**demoteParticipantToMember**](docs/GroupApi.md#demoteparticipanttomember) | **POST** /group/participants/demote | Demote participants to member
*GroupApi* | [**exportGroupParticipants**](docs/GroupApi.md#exportgroupparticipants) | **GET** /group/participants/export | Export group participants as CSV
*GroupApi* | [**getGroupInfoFromLink**](docs/GroupApi.md#getgroupinfofromlink) | **GET** /group/info-from-link | Get group information from invitation link
*GroupApi* | [**getGroupParticipantRequests**](docs/GroupApi.md#getgroupparticipantrequests) | **GET** /group/participant-requests | Get list of participant requests to join group
*GroupApi* | [**getGroupParticipants**](docs/GroupApi.md#getgroupparticipants) | **GET** /group/participants | Get list of participants in a group
*GroupApi* | [**groupInfo**](docs/GroupApi.md#groupinfo) | **GET** /group/info | Group Info
*GroupApi* | [**groupInviteLink**](docs/GroupApi.md#groupinvitelink) | **GET** /group/invite-link | Group Invite Link
*GroupApi* | [**joinGroupWithLink**](docs/GroupApi.md#joingroupwithlink) | **POST** /group/join-with-link | Join group with link
*GroupApi* | [**leaveGroup**](docs/GroupApi.md#leavegroup) | **POST** /group/leave | Leave group
*GroupApi* | [**promoteParticipantToAdmin**](docs/GroupApi.md#promoteparticipanttoadmin) | **POST** /group/participants/promote | Promote participants to admin
*GroupApi* | [**rejectGroupParticipantRequest**](docs/GroupApi.md#rejectgroupparticipantrequest) | **POST** /group/participant-requests/reject | Reject participant request to join group
*GroupApi* | [**removeParticipantFromGroup**](docs/GroupApi.md#removeparticipantfromgroup) | **POST** /group/participants/remove | Remove participants from group
*GroupApi* | [**setGroupAnnounce**](docs/GroupApi.md#setgroupannounce) | **POST** /group/announce | Set group announce mode
*GroupApi* | [**setGroupLocked**](docs/GroupApi.md#setgrouplocked) | **POST** /group/locked | Set group locked status
*GroupApi* | [**setGroupName**](docs/GroupApi.md#setgroupname) | **POST** /group/name | Set group name
*GroupApi* | [**setGroupPhoto**](docs/GroupApi.md#setgroupphoto) | **POST** /group/photo | Set group photo
*GroupApi* | [**setGroupTopic**](docs/GroupApi.md#setgrouptopic) | **POST** /group/topic | Set group topic
*MessageApi* | [**deleteMessage**](docs/MessageApi.md#deletemessage) | **POST** /message/{message_id}/delete | Delete Message
*MessageApi* | [**downloadMessageMedia**](docs/MessageApi.md#downloadmessagemedia) | **GET** /message/{message_id}/download | Download media from message
*MessageApi* | [**reactMessage**](docs/MessageApi.md#reactmessage) | **POST** /message/{message_id}/reaction | Send reaction to message
*MessageApi* | [**readMessage**](docs/MessageApi.md#readmessage) | **POST** /message/{message_id}/read | Mark as read message
*MessageApi* | [**revokeMessage**](docs/MessageApi.md#revokemessage) | **POST** /message/{message_id}/revoke | Revoke Message
*MessageApi* | [**starMessage**](docs/MessageApi.md#starmessage) | **POST** /message/{message_id}/star | Star message
*MessageApi* | [**unstarMessage**](docs/MessageApi.md#unstarmessage) | **POST** /message/{message_id}/unstar | Unstar message
*MessageApi* | [**updateMessage**](docs/MessageApi.md#updatemessage) | **POST** /message/{message_id}/update | Edit message by message ID before 15 minutes
*NewsletterApi* | [**unfollowNewsletter**](docs/NewsletterApi.md#unfollownewsletter) | **POST** /newsletter/unfollow | Unfollow newsletter
*SendApi* | [**sendAudio**](docs/SendApi.md#sendaudio) | **POST** /send/audio | Send Audio
*SendApi* | [**sendChatPresence**](docs/SendApi.md#sendchatpresence) | **POST** /send/chat-presence | Send chat presence (typing indicator)
*SendApi* | [**sendContact**](docs/SendApi.md#sendcontact) | **POST** /send/contact | Send Contact
*SendApi* | [**sendFile**](docs/SendApi.md#sendfile) | **POST** /send/file | Send File
*SendApi* | [**sendImage**](docs/SendApi.md#sendimage) | **POST** /send/image | Send Image
*SendApi* | [**sendLink**](docs/SendApi.md#sendlink) | **POST** /send/link | Send Link
*SendApi* | [**sendLocation**](docs/SendApi.md#sendlocation) | **POST** /send/location | Send Location
*SendApi* | [**sendMessage**](docs/SendApi.md#sendmessage) | **POST** /send/message | Send Message
*SendApi* | [**sendPoll**](docs/SendApi.md#sendpoll) | **POST** /send/poll | Send Poll / Vote
*SendApi* | [**sendPresence**](docs/SendApi.md#sendpresence) | **POST** /send/presence | Send presence status
*SendApi* | [**sendSticker**](docs/SendApi.md#sendsticker) | **POST** /send/sticker | Send Sticker
*SendApi* | [**sendVideo**](docs/SendApi.md#sendvideo) | **POST** /send/video | Send Video
*UserApi* | [**userAvatar**](docs/UserApi.md#useravatar) | **GET** /user/avatar | User Avatar
*UserApi* | [**userBusinessProfile**](docs/UserApi.md#userbusinessprofile) | **GET** /user/business-profile | Get Business Profile Information
*UserApi* | [**userChangeAvatar**](docs/UserApi.md#userchangeavatar) | **POST** /user/avatar | User Change Avatar
*UserApi* | [**userChangePushName**](docs/UserApi.md#userchangepushname) | **POST** /user/pushname | User Change Push Name
*UserApi* | [**userCheck**](docs/UserApi.md#usercheck) | **GET** /user/check | Check if user is on WhatsApp
*UserApi* | [**userInfo**](docs/UserApi.md#userinfo) | **GET** /user/info | User Info
*UserApi* | [**userMyContacts**](docs/UserApi.md#usermycontacts) | **GET** /user/my/contacts | Get list of user contacts
*UserApi* | [**userMyGroups**](docs/UserApi.md#usermygroups) | **GET** /user/my/groups | User My List Groups
*UserApi* | [**userMyNewsletter**](docs/UserApi.md#usermynewsletter) | **GET** /user/my/newsletters | User My List Groups
*UserApi* | [**userMyPrivacy**](docs/UserApi.md#usermyprivacy) | **GET** /user/my/privacy | User My Privacy Setting


### Documentation For Models

 - [AddDeviceRequest](docs/AddDeviceRequest.md)
 - [AppStatus200Response](docs/AppStatus200Response.md)
 - [AppStatus200ResponseResults](docs/AppStatus200ResponseResults.md)
 - [ApproveGroupParticipantRequestRequest](docs/ApproveGroupParticipantRequestRequest.md)
 - [ArchiveChatRequest](docs/ArchiveChatRequest.md)
 - [ArchiveChatResponse](docs/ArchiveChatResponse.md)
 - [ArchiveChatResponseResults](docs/ArchiveChatResponseResults.md)
 - [BusinessProfileResponse](docs/BusinessProfileResponse.md)
 - [BusinessProfileResponseResults](docs/BusinessProfileResponseResults.md)
 - [BusinessProfileResponseResultsBusinessHoursInner](docs/BusinessProfileResponseResultsBusinessHoursInner.md)
 - [BusinessProfileResponseResultsCategoriesInner](docs/BusinessProfileResponseResultsCategoriesInner.md)
 - [Chat](docs/Chat.md)
 - [ChatListResponse](docs/ChatListResponse.md)
 - [ChatListResponseResults](docs/ChatListResponseResults.md)
 - [ChatListResponseResultsPagination](docs/ChatListResponseResultsPagination.md)
 - [ChatMessage](docs/ChatMessage.md)
 - [ChatMessagesResponse](docs/ChatMessagesResponse.md)
 - [ChatMessagesResponseResults](docs/ChatMessagesResponseResults.md)
 - [ChatMessagesResponseResultsPagination](docs/ChatMessagesResponseResultsPagination.md)
 - [ChatwootSyncHistory409Response](docs/ChatwootSyncHistory409Response.md)
 - [ChatwootSyncHistory409ResponseResults](docs/ChatwootSyncHistory409ResponseResults.md)
 - [ChatwootSyncHistoryRequest](docs/ChatwootSyncHistoryRequest.md)
 - [ChatwootSyncResponse](docs/ChatwootSyncResponse.md)
 - [ChatwootSyncResponseResults](docs/ChatwootSyncResponseResults.md)
 - [ChatwootSyncStatusResponse](docs/ChatwootSyncStatusResponse.md)
 - [ChatwootSyncStatusResponseResults](docs/ChatwootSyncStatusResponseResults.md)
 - [CreateGroupRequest](docs/CreateGroupRequest.md)
 - [CreateGroupResponse](docs/CreateGroupResponse.md)
 - [CreateGroupResponseResults](docs/CreateGroupResponseResults.md)
 - [DeviceAddResponse](docs/DeviceAddResponse.md)
 - [DeviceInfo](docs/DeviceInfo.md)
 - [DeviceInfoResponse](docs/DeviceInfoResponse.md)
 - [DeviceListResponse](docs/DeviceListResponse.md)
 - [DeviceResponse](docs/DeviceResponse.md)
 - [DeviceResponseResultsInner](docs/DeviceResponseResultsInner.md)
 - [DeviceStatusResponse](docs/DeviceStatusResponse.md)
 - [DeviceStatusResponseResults](docs/DeviceStatusResponseResults.md)
 - [DownloadMessageMedia200Response](docs/DownloadMessageMedia200Response.md)
 - [DownloadMessageMedia200ResponseResults](docs/DownloadMessageMedia200ResponseResults.md)
 - [ErrorBadRequest](docs/ErrorBadRequest.md)
 - [ErrorInternalServer](docs/ErrorInternalServer.md)
 - [ErrorNotFound](docs/ErrorNotFound.md)
 - [ErrorUnauthorized](docs/ErrorUnauthorized.md)
 - [GenericResponse](docs/GenericResponse.md)
 - [GetGroupInviteLinkResponse](docs/GetGroupInviteLinkResponse.md)
 - [GetGroupInviteLinkResponseResults](docs/GetGroupInviteLinkResponseResults.md)
 - [GroupInfoFromLinkResponse](docs/GroupInfoFromLinkResponse.md)
 - [GroupInfoFromLinkResponseResults](docs/GroupInfoFromLinkResponseResults.md)
 - [GroupInfoResponse](docs/GroupInfoResponse.md)
 - [GroupParticipantItem](docs/GroupParticipantItem.md)
 - [GroupParticipantRequestListResponse](docs/GroupParticipantRequestListResponse.md)
 - [GroupParticipantRequestListResponseResults](docs/GroupParticipantRequestListResponseResults.md)
 - [GroupParticipantRequestListResponseResultsDataInner](docs/GroupParticipantRequestListResponseResultsDataInner.md)
 - [GroupParticipantsResponse](docs/GroupParticipantsResponse.md)
 - [GroupParticipantsResult](docs/GroupParticipantsResult.md)
 - [JoinGroupWithLinkRequest](docs/JoinGroupWithLinkRequest.md)
 - [LabelChatRequest](docs/LabelChatRequest.md)
 - [LabelChatResponse](docs/LabelChatResponse.md)
 - [LabelChatResponseResults](docs/LabelChatResponseResults.md)
 - [LeaveGroupRequest](docs/LeaveGroupRequest.md)
 - [LoginResponse](docs/LoginResponse.md)
 - [LoginResponseResults](docs/LoginResponseResults.md)
 - [LoginWithCodeResponse](docs/LoginWithCodeResponse.md)
 - [LoginWithCodeResponseResults](docs/LoginWithCodeResponseResults.md)
 - [ManageParticipantRequest](docs/ManageParticipantRequest.md)
 - [ManageParticipantResponse](docs/ManageParticipantResponse.md)
 - [ManageParticipantResponseResultsInner](docs/ManageParticipantResponseResultsInner.md)
 - [MyListContacts](docs/MyListContacts.md)
 - [MyListContactsResponse](docs/MyListContactsResponse.md)
 - [MyListContactsResponseResults](docs/MyListContactsResponseResults.md)
 - [Newsletter](docs/Newsletter.md)
 - [NewsletterResponse](docs/NewsletterResponse.md)
 - [NewsletterResponseResults](docs/NewsletterResponseResults.md)
 - [NewsletterState](docs/NewsletterState.md)
 - [NewsletterThreadMetadata](docs/NewsletterThreadMetadata.md)
 - [NewsletterThreadMetadataDescription](docs/NewsletterThreadMetadataDescription.md)
 - [NewsletterThreadMetadataName](docs/NewsletterThreadMetadataName.md)
 - [NewsletterThreadMetadataPicture](docs/NewsletterThreadMetadataPicture.md)
 - [NewsletterThreadMetadataPreview](docs/NewsletterThreadMetadataPreview.md)
 - [NewsletterThreadMetadataSettings](docs/NewsletterThreadMetadataSettings.md)
 - [NewsletterThreadMetadataSettingsReactionCodes](docs/NewsletterThreadMetadataSettingsReactionCodes.md)
 - [NewsletterViewerMetadata](docs/NewsletterViewerMetadata.md)
 - [PinChatRequest](docs/PinChatRequest.md)
 - [PinChatResponse](docs/PinChatResponse.md)
 - [PinChatResponseResults](docs/PinChatResponseResults.md)
 - [ReactMessageRequest](docs/ReactMessageRequest.md)
 - [ReadMessageRequest](docs/ReadMessageRequest.md)
 - [RejectGroupParticipantRequestRequest](docs/RejectGroupParticipantRequestRequest.md)
 - [RevokeMessageRequest](docs/RevokeMessageRequest.md)
 - [SendChatPresenceRequest](docs/SendChatPresenceRequest.md)
 - [SendContactRequest](docs/SendContactRequest.md)
 - [SendLinkRequest](docs/SendLinkRequest.md)
 - [SendLocationRequest](docs/SendLocationRequest.md)
 - [SendMessageRequest](docs/SendMessageRequest.md)
 - [SendPollRequest](docs/SendPollRequest.md)
 - [SendPresenceRequest](docs/SendPresenceRequest.md)
 - [SendResponse](docs/SendResponse.md)
 - [SendResponseResults](docs/SendResponseResults.md)
 - [SetDisappearingTimerRequest](docs/SetDisappearingTimerRequest.md)
 - [SetDisappearingTimerResponse](docs/SetDisappearingTimerResponse.md)
 - [SetDisappearingTimerResponseResults](docs/SetDisappearingTimerResponseResults.md)
 - [SetGroupAnnounceRequest](docs/SetGroupAnnounceRequest.md)
 - [SetGroupLockedRequest](docs/SetGroupLockedRequest.md)
 - [SetGroupNameRequest](docs/SetGroupNameRequest.md)
 - [SetGroupPhotoResponse](docs/SetGroupPhotoResponse.md)
 - [SetGroupPhotoResponseResults](docs/SetGroupPhotoResponseResults.md)
 - [SetGroupTopicRequest](docs/SetGroupTopicRequest.md)
 - [UnfollowNewsletterRequest](docs/UnfollowNewsletterRequest.md)
 - [UpdateMessageRequest](docs/UpdateMessageRequest.md)
 - [UserAvatarResponse](docs/UserAvatarResponse.md)
 - [UserAvatarResponseResults](docs/UserAvatarResponseResults.md)
 - [UserChangePushNameRequest](docs/UserChangePushNameRequest.md)
 - [UserCheckResponse](docs/UserCheckResponse.md)
 - [UserCheckResponseResults](docs/UserCheckResponseResults.md)
 - [UserGroupResponse](docs/UserGroupResponse.md)
 - [UserGroupResponseResults](docs/UserGroupResponseResults.md)
 - [UserGroupResponseResultsDataInner](docs/UserGroupResponseResultsDataInner.md)
 - [UserGroupResponseResultsDataInnerParticipantsInner](docs/UserGroupResponseResultsDataInnerParticipantsInner.md)
 - [UserInfoResponse](docs/UserInfoResponse.md)
 - [UserInfoResponseResults](docs/UserInfoResponseResults.md)
 - [UserInfoResponseResultsDevicesInner](docs/UserInfoResponseResultsDevicesInner.md)
 - [UserPrivacyResponse](docs/UserPrivacyResponse.md)
 - [UserPrivacyResponseResults](docs/UserPrivacyResponseResults.md)


<a id="documentation-for-authorization"></a>
## Documentation For Authorization


Authentication schemes defined for the API:
<a id="basicAuth"></a>
### basicAuth

- **Type**: HTTP basic authentication

