import 'package:flutter/material.dart';
import 'package:vdemo/features/auth/screens/login_screen.dart';
import 'package:vdemo/features/auth/screens/splash_screen.dart';
import 'package:vdemo/features/users/screens/users.dart';
import 'package:vdemo/features/video_call/screens/join_screen.dart';
import 'package:vdemo/features/video_call/screens/video_call_screen.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case '/LoginScreen':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case '/Users':
        return MaterialPageRoute(builder: (_) => const UserListScreen());
      case '/JoinScreen':
        return MaterialPageRoute(builder: (_) => JoinScreen());
      case '/VideoCallScreen':
        if (args is Map) {
          return MaterialPageRoute(
            builder: (_) => VideoCalling(channelName: args['channelName']),
          );
        }
        return _errorRoute();
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) =>
          const Scaffold(body: Center(child: Text('No route defined'))),
    );
  }
}
