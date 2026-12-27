# VoiceCallDetailsMedia

Cumulative counters from the voice worker. Absent with worker v0.2.0 and earlier.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**relay_port** | **number** | Relay port that completed the handshake | [optional] [default to undefined]
**codec** | **string** | Outbound audio codec | [optional] [default to undefined]
**packets_sent** | **number** | Audio and video RTP packets sent | [default to undefined]
**packets_received** | **number** | Authenticated RTP packets received | [default to undefined]
**auth_failures** | **number** | Media packets that failed authentication | [default to undefined]
**unknown_payloads** | **number** | Authenticated RTP packets with an unsupported payload type | [default to undefined]
**late_audio** | **number** | Audio dropped as late or duplicate | [default to undefined]
**decode_failures** | **number** | Audio packets the codec could not decode | [default to undefined]

## Example

```typescript
import { VoiceCallDetailsMedia } from '@aldinokemal2104/gowa-sdk-node';

const instance: VoiceCallDetailsMedia = {
    relay_port,
    codec,
    packets_sent,
    packets_received,
    auth_failures,
    unknown_payloads,
    late_audio,
    decode_failures,
};
```

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)
