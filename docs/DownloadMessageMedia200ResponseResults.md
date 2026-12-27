# DownloadMessageMedia200ResponseResults


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**status** | **string** |  | [optional] [default to undefined]
**message_id** | **string** |  | [optional] [default to undefined]
**media_type** | **string** |  | [optional] [default to undefined]
**filename** | **string** |  | [optional] [default to undefined]
**file_path** | **string** | Relative GOWA path under statics/media for local or S3 storage. Use file_url to fetch the file. | [optional] [default to undefined]
**file_url** | **string** | Saved file URL under /statics. While any key is active, use the full signed URL with the same Authorization header. A Device API key needs whatsapp:read. Otherwise send Basic Auth when statics_require_auth is true. | [optional] [default to undefined]
**file_size** | **number** |  | [optional] [default to undefined]

## Example

```typescript
import { DownloadMessageMedia200ResponseResults } from '@aldinokemal2104/gowa-sdk-node';

const instance: DownloadMessageMedia200ResponseResults = {
    status,
    message_id,
    media_type,
    filename,
    file_path,
    file_url,
    file_size,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
