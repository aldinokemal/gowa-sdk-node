# AppInfo200ResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**version** | **string** |  | [optional] [default to undefined]
**os** | **string** |  | [optional] [default to undefined]
**base_path** | **string** |  | [optional] [default to undefined]
**statics_require_auth** | **boolean** | When true, /statics requires authentication. While any device has a key, use the signed URL from REST and send the same Authorization header. Older servers omit this field. | [optional] [default to false]
**max_file_size** | **number** | Max document upload size in bytes | [optional] [default to undefined]
**max_video_size** | **number** | Max video upload size in bytes | [optional] [default to undefined]
**max_image_size** | **number** | Max image upload size in bytes | [optional] [default to undefined]
**chatwoot_enabled** | **boolean** | Whether Chatwoot integration routes are registered | [optional] [default to undefined]
**remove_avatar** | **boolean** | Supports removing the selected account\&#39;s profile photo. | [optional] [default to undefined]
**newsletter_management** | **boolean** | Supports creating channels and muting or unmuting their notifications. | [optional] [default to undefined]
**profile_about** | **boolean** | Supports editing profile About text. | [optional] [default to undefined]
**group_membership_settings** | **boolean** | Supports member add mode and join approval changes. | [optional] [default to undefined]
**poll_vote** | **boolean** | Supports voting on stored polls. | [optional] [default to undefined]
**chat_mute** | **boolean** | Supports muting and unmuting chats. | [optional] [default to undefined]
**delete_chat** | **boolean** | Supports deleting a chat and its local history. | [optional] [default to undefined]
**privacy_update** | **boolean** | Supports changing privacy settings with POST /user/my/privacy. | [optional] [default to undefined]
**video_note** | **boolean** | Supports &#x60;as_note&#x60; on POST /send/video. | [optional] [default to undefined]
**status_styling** | **boolean** | Supports colors and fonts for text statuses. | [optional] [default to undefined]
**custom_link_preview** | **boolean** | Supports custom titles, descriptions and thumbnail URLs. | [optional] [default to undefined]
**blast_sends** | **boolean** | Whether the REST Blast endpoints are available. Use this to enable Blast in the dashboard. | [optional] [default to undefined]
**scheduled_sends** | **boolean** | Whether send endpoints accept schedule fields and the /send/schedules routes exist | [optional] [default to undefined]
**device_proxy** | **boolean** | Whether devices accept their own proxy (proxy_url on POST /devices and the /devices/{device_id}/proxy routes). Absent before v10. | [optional] [default to undefined]
**device_api_keys** | **boolean** | Whether administrators can issue Device API keys. True only with complete APP_BASIC_AUTH credentials and APP_STATICS_REQUIRE_AUTH&#x3D;true. Older servers omit this field. | [optional] [default to undefined]
**login_code_body** | **boolean** | Whether the pairing phone number can be sent in the request body. | [optional] [default to undefined]
**ws_events** | **boolean** | Whether /ws accepts an events query parameter and sends the selected webhook events. Older servers omit this field. | [optional] [default to undefined]
**chatwoot_device_auto_create** | **boolean** | Whether PUT /devices/{device_id}/chatwoot/config can use auto_create and inbox_name in place of inbox_id. True only when Chatwoot is enabled and CHATWOOT_WEBHOOK_URL gives an absolute HTTP(S) webhook URL. Unrelated to the CHATWOOT_AUTO_CREATE setting. | [optional] [default to undefined]
**labels** | **boolean** | Whether the /labels routes, POST /chat/{chat_jid}/label, the label_id chat filter and chat labels are available. Older servers omit this field. | [optional] [default to undefined]
**voip** | [**AppInfo200ResponseResultsVoip**](AppInfo200ResponseResultsVoip.md) |  | [optional] [default to undefined]
**voice_calls** | **boolean** | Direct voice controls and browser audio are available on this server. Each device must also meet the proxy and login requirements. | [optional] [default to false]
**video_calls** | **boolean** | The server and verified worker support experimental 1:1 browser video. A missing or false flag means video is unavailable. | [optional] [default to false]
**call_media** | **boolean** | Playback and recording are available for opted-in calls. | [optional] [default to false]
**webhook_headers** | **boolean** | Whether device webhooks accept webhook_headers and several comma-separated URLs. Absent before v10. | [optional] [default to undefined]

## Example

```typescript
import { AppInfo200ResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: AppInfo200ResponseResults = {
    version,
    os,
    base_path,
    statics_require_auth,
    max_file_size,
    max_video_size,
    max_image_size,
    chatwoot_enabled,
    remove_avatar,
    newsletter_management,
    profile_about,
    group_membership_settings,
    poll_vote,
    chat_mute,
    delete_chat,
    privacy_update,
    video_note,
    status_styling,
    custom_link_preview,
    blast_sends,
    scheduled_sends,
    device_proxy,
    device_api_keys,
    login_code_body,
    ws_events,
    chatwoot_device_auto_create,
    labels,
    voip,
    voice_calls,
    video_calls,
    call_media,
    webhook_headers,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
