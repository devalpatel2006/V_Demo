// lib/screens/join_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vdemo/core/constants/app_config.dart';
import 'package:vdemo/core/constants/app_images.dart';
import 'package:vdemo/core/widgets/app_button.dart';

class JoinScreen extends StatefulWidget {
  const JoinScreen({super.key});

  @override
  State<JoinScreen> createState() => _JoinScreenState();
}

class _JoinScreenState extends State<JoinScreen> {
  final TextEditingController _controller = TextEditingController(
    text: AppConfig.defaultChannelName,
  );

  void _join() {
    if (_controller.text.trim().isEmpty) return;
    Navigator.pushNamed(
      context,
      '/VideoCallScreen',
      arguments: <String, dynamic>{"channelName": _controller.text.trim()},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Join Meeting")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(AppImages.MeetingIcon, height: 100.h, width: 100.w),
            SizedBox(height: 40.h),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Meeting Code",
              ),
            ),
            SizedBox(height: 40.h),
            AppButton(text: "Join Meeting", onPressed: _join),
          ],
        ),
      ),
    );
  }
}
