import 'package:flutter/material.dart';
import 'package:rock_paper_scissor/screens/game/game_screen.dart';
import 'package:rock_paper_scissor/screens/game/guide_screen.dart';
import 'package:rock_paper_scissor/screens/splash/splash_screen.dart';
import 'package:rock_paper_scissor/screens/welcome/welcome_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return _fadeRoute(const SplashScreen());
      case '/welcome':
        return _slideFromBottomRoute(const WelcomeScreen());
      case '/game':
        return _fadeRoute(const GameScreen());
      case '/guide':
        return _slideFromRightRoute(const GuideScreen());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('No route defined'))),
        );
    }
  }

  static PageRouteBuilder _fadeRoute(Widget page) => PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, anim, __, child) =>
        FadeTransition(opacity: anim, child: child),
    transitionDuration: const Duration(milliseconds: 300),
  );

  static PageRouteBuilder _slideFromRightRoute(Widget page) => PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, anim, __, child) => SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(1.0, 0.0),
        end: Offset.zero,
      ).animate(anim),
      child: child,
    ),
    transitionDuration: const Duration(milliseconds: 300),
  );

  static PageRouteBuilder _slideFromBottomRoute(Widget page) =>
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, anim, __, child) => SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.0, 1.0),
            end: Offset.zero,
          ).animate(anim),
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 300),
      );
}
