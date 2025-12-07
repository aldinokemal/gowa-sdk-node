## @aldinokemal/sdk-node-whatsapp-web-multidevice@6.12.0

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
npm install @aldinokemal/sdk-node-whatsapp-web-multidevice@6.12.0 --save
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
*ChatApi* | [**getChatMessages**](docs/ChatApi.md#getchatmessages) | **GET** /chat/{chat_jid}/messages | Get messages from a specific chat
*ChatApi* | [**labelChat**](docs/ChatApi.md#labelchat) | **POST** /chat/{chat_jid}/label | Label or unlabel a chat
*ChatApi* | [**listChats**](docs/ChatApi.md#listchats) | **GET** /chats | Get list of chats
*ChatApi* | [**pinChat**](docs/ChatApi.md#pinchat) | **POST** /chat/{chat_jid}/pin | Pin or unpin a chat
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

 - [ApproveGroupParticipantRequestRequest](docs/ApproveGroupParticipantRequestRequest.md)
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
 - [CreateGroupRequest](docs/CreateGroupRequest.md)
 - [CreateGroupResponse](docs/CreateGroupResponse.md)
 - [CreateGroupResponseResults](docs/CreateGroupResponseResults.md)
 - [DeviceResponse](docs/DeviceResponse.md)
 - [DeviceResponseResultsInner](docs/DeviceResponseResultsInner.md)
 - [ErrorBadRequest](docs/ErrorBadRequest.md)
 - [ErrorInternalServer](docs/ErrorInternalServer.md)
 - [ErrorNotFound](docs/ErrorNotFound.md)
 - [ErrorUnauthorized](docs/ErrorUnauthorized.md)
 - [GenericResponse](docs/GenericResponse.md)
 - [GetGroupInviteLinkResponse](docs/GetGroupInviteLinkResponse.md)
 - [GetGroupInviteLinkResponseResults](docs/GetGroupInviteLinkResponseResults.md)
 - [Group](docs/Group.md)
 - [GroupInfoFromLinkResponse](docs/GroupInfoFromLinkResponse.md)
 - [GroupInfoFromLinkResponseResults](docs/GroupInfoFromLinkResponseResults.md)
 - [GroupInfoResponse](docs/GroupInfoResponse.md)
 - [GroupParticipantItem](docs/GroupParticipantItem.md)
 - [GroupParticipantRequestListResponse](docs/GroupParticipantRequestListResponse.md)
 - [GroupParticipantRequestListResponseResults](docs/GroupParticipantRequestListResponseResults.md)
 - [GroupParticipantRequestListResponseResultsDataInner](docs/GroupParticipantRequestListResponseResultsDataInner.md)
 - [GroupParticipantsResponse](docs/GroupParticipantsResponse.md)
 - [GroupParticipantsResult](docs/GroupParticipantsResult.md)
 - [GroupResponse](docs/GroupResponse.md)
 - [GroupResponseResults](docs/GroupResponseResults.md)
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
 - [Participant](docs/Participant.md)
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
 - [UserGroupInfoResponse](docs/UserGroupInfoResponse.md)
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

