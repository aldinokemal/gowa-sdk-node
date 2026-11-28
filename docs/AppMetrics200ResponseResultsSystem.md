# AppMetrics200ResponseResultsSystem


## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**started_at** | **string** |  | [optional] [default to undefined]
**uptime_seconds** | **number** |  | [optional] [default to undefined]
**go_version** | **string** |  | [optional] [default to undefined]
**cpu_seconds** | **number** |  | [optional] [default to undefined]
**memory** | [**AppMetrics200ResponseResultsSystemMemory**](AppMetrics200ResponseResultsSystemMemory.md) |  | [optional] [default to undefined]
**folders** | [**{ [key: string]: AppMetrics200ResponseResultsSystemFoldersValue; }**](AppMetrics200ResponseResultsSystemFoldersValue.md) |  | [optional] [default to undefined]
**filesystem** | [**AppMetrics200ResponseResultsSystemFilesystem**](AppMetrics200ResponseResultsSystemFilesystem.md) |  | [optional] [default to undefined]

## Example

```typescript
import { AppMetrics200ResponseResultsSystem } from '@aldinokemal2104/gowa-sdk-node';

const instance: AppMetrics200ResponseResultsSystem = {
    started_at,
    uptime_seconds,
    go_version,
    cpu_seconds,
    memory,
    folders,
    filesystem,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
