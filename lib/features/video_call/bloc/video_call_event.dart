import 'package:equatable/equatable.dart';

abstract class VideoCallEvent extends Equatable {
  const VideoCallEvent();

  @override
  List<Object?> get props => [];
}

class JoinChannel extends VideoCallEvent {}

class RemoteUserJoined extends VideoCallEvent {
  final int uid;
  const RemoteUserJoined(this.uid);

  @override
  List<Object?> get props => [uid];
}

class RemoteUserLeft extends VideoCallEvent {
  const RemoteUserLeft();
}

class ToggleMute extends VideoCallEvent {}

class ToggleVideo extends VideoCallEvent {}

class ToggleScreenShare extends VideoCallEvent {}
