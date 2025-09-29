import 'package:flutter_bloc/flutter_bloc.dart';

import 'video_call_event.dart';
import 'video_call_state.dart';

class VideoCallBloc extends Bloc<VideoCallEvent, VideoCallState> {
  VideoCallBloc() : super(const VideoCallState()) {
    on<JoinChannel>((event, emit) => emit(state.copyWith(localJoined: true)));

    on<RemoteUserJoined>(
      (event, emit) => emit(state.copyWith(remoteUid: event.uid)),
    );

    on<RemoteUserLeft>((event, emit) => emit(state.copyWith(remoteUid: null)));

    on<ToggleMute>((event, emit) => emit(state.copyWith(muted: !state.muted)));

    on<ToggleVideo>(
      (event, emit) =>
          emit(state.copyWith(videoDisabled: !state.videoDisabled)),
    );

    // Handle screen share toggle
    on<ToggleScreenShare>(
      (event, emit) =>
          emit(state.copyWith(screenSharing: !state.screenSharing)),
    );
  }
}
