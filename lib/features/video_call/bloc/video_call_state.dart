import 'package:equatable/equatable.dart';

class VideoCallState extends Equatable {
  final bool localJoined;
  final int? remoteUid;
  final bool muted;
  final bool videoDisabled;
  final bool screenSharing;
  final int? screenSharerUid;

  const VideoCallState({
    this.localJoined = false,
    this.remoteUid,
    this.muted = false,
    this.videoDisabled = false,
    this.screenSharing = false,
    this.screenSharerUid,
  });

  VideoCallState copyWith({
    bool? localJoined,
    int? remoteUid,
    bool? muted,
    bool? videoDisabled,
    bool? screenSharing,
    int? screenSharerUid,
  }) {
    return VideoCallState(
      localJoined: localJoined ?? this.localJoined,
      remoteUid: remoteUid ?? this.remoteUid,
      muted: muted ?? this.muted,
      videoDisabled: videoDisabled ?? this.videoDisabled,
      screenSharing: screenSharing ?? this.screenSharing,
      screenSharerUid: screenSharerUid ?? this.screenSharerUid,
    );
  }

  @override
  List<Object?> get props => [
    localJoined,
    remoteUid ?? -1,
    muted,
    videoDisabled,
    screenSharing,
    screenSharerUid ?? 0,
  ];
}
