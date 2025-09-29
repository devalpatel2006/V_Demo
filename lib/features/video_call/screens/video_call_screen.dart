import 'dart:io';

import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vdemo/core/constants/app_colors.dart';
import 'package:vdemo/core/constants/app_config.dart';
import 'package:vdemo/features/video_call/bloc/video_call_bloc.dart';
import 'package:vdemo/features/video_call/bloc/video_call_event.dart';
import 'package:vdemo/features/video_call/bloc/video_call_state.dart';

class VideoCalling extends StatelessWidget {
  String channelName = AppConfig.defaultChannelName;
  String token = AppConfig.AgoraToken;
  VideoCalling({super.key, required this.channelName});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => VideoCallBloc(),
      child: VideoCallScreen(channelName: channelName),
    );
  }
}

class VideoCallScreen extends StatefulWidget {
  final String channelName;
  const VideoCallScreen({super.key, required this.channelName});
  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  late RtcEngine _engine;
  late VideoCallBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = context.read<VideoCallBloc>();
    initAgora();
  }

  Future<void> initAgora() async {
    // Request permissions
    await [Permission.camera, Permission.microphone].request();

    // Create engine
    _engine = createAgoraRtcEngine();
    await _engine.initialize(
      RtcEngineContext(
        appId: AppConfig.APP_ID,
        channelProfile: ChannelProfileType.channelProfileLiveBroadcasting,
      ),
    );

    _engine.registerEventHandler(
      RtcEngineEventHandler(
        onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
          bloc.add(JoinChannel());
        },
        onUserJoined: (connection, uid, elapsed) {
          bloc.add(RemoteUserJoined(uid));
        },
        onUserOffline: (connection, uid, reason) {
          bloc.add(const RemoteUserLeft());
        },
      ),
    );

    await _engine.setClientRole(role: ClientRoleType.clientRoleBroadcaster);
    await _engine.enableVideo();
    await _engine.startPreview();

    await _engine.joinChannel(
      token: AppConfig.AgoraToken,
      channelId: widget.channelName,
      uid: 0,
      options: const ChannelMediaOptions(),
    );
  }

  @override
  void dispose() {
    _engine.leaveChannel();
    _engine.release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<VideoCallBloc, VideoCallState>(
        builder: (context, state) {
          return Stack(
            children: [
              // Remote Video
              state.remoteUid != null
                  ? AgoraVideoView(
                      controller: VideoViewController.remote(
                        rtcEngine: _engine,
                        canvas: VideoCanvas(uid: state.remoteUid),
                        connection: RtcConnection(
                          channelId: widget.channelName,
                        ),
                      ),
                    )
                  : Center(
                      child: Text(
                        'Waiting for remote user...',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18.sp),
                      ),
                    ),

              // Local Video Preview
              Positioned(
                top: 40.h,
                right: 20.w,
                width: 120.w,
                height: 160.h,
                child: state.localJoined
                    ? AgoraVideoView(
                        controller: VideoViewController(
                          rtcEngine: _engine,
                          canvas: const VideoCanvas(uid: 0),
                        ),
                      )
                    : Container(
                        width: 50.w,
                        height: 50.h,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.black),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Center(child: const CircularProgressIndicator()),
                      ),
              ),

              // Controls
              Positioned(
                bottom: 40.h,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Mute/Unmute
                    IconButton(
                      icon: Icon(
                        state.muted ? Icons.mic_off : Icons.mic,
                        color: AppColors.white,
                        size: 30.sp,
                      ),
                      onPressed: () {
                        bloc.add(ToggleMute());
                        _engine.muteLocalAudioStream(!state.muted);
                      },
                    ),
                    SizedBox(width: 20.w),
                    IconButton(
                      icon: Icon(
                        state.screenSharing ? Icons.stop : Icons.screen_share,
                        color: AppColors.white,
                        size: 30.sp,
                      ),
                      onPressed: () async {
                        bloc.add(ToggleScreenShare());
                        await _toggleScreenShare(state.screenSharing);
                      },
                    ),
                    SizedBox(width: 20.w),
                    // Video On/Off
                    IconButton(
                      icon: Icon(
                        state.videoDisabled
                            ? Icons.videocam_off
                            : Icons.videocam,
                        color: AppColors.white,
                        size: 30.sp,
                      ),
                      onPressed: () {
                        bloc.add(ToggleVideo());
                        _engine.muteLocalVideoStream(!state.videoDisabled);
                      },
                    ),
                    SizedBox(width: 20.w),
                    // Hang Up
                    IconButton(
                      icon: Icon(
                        Icons.call_end,
                        color: AppColors.red,
                        size: 30.sp,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _toggleScreenShare(bool screenSharing) async {
    if (!screenSharing) {
      if (Platform.isAndroid) {
        await _engine.startScreenCapture(
          const ScreenCaptureParameters2(
            captureAudio: false,
            captureVideo: true,
            videoParams: ScreenVideoParameters(
              dimensions: VideoDimensions(width: 1280, height: 720),
              frameRate: 15,
              bitrate: 800,
            ),
          ),
        );
      } else if (Platform.isWindows || Platform.isMacOS) {
        await _engine.startScreenCaptureByDisplayId(
          displayId: 0,
          regionRect: const Rectangle(x: 0, y: 0, width: 0, height: 0),
          captureParams: const ScreenCaptureParameters(
            frameRate: 15,
            bitrate: 800,
            dimensions: VideoDimensions(width: 1280, height: 720),
          ),
        );
      } else if (Platform.isIOS) {}
      await _engine.updateChannelMediaOptions(
        const ChannelMediaOptions(
          publishScreenCaptureVideo: true,
          publishCameraTrack: false,
        ),
      );
    } else {
      await _engine.stopScreenCapture();
      await _engine.updateChannelMediaOptions(
        const ChannelMediaOptions(
          publishScreenCaptureVideo: false,
          publishCameraTrack: true,
        ),
      );
    }
  }
}
