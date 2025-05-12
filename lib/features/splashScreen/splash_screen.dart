
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/features/splashScreen/splash_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/helpers/path_images.dart';
import '../../core/theming/colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late SplashController _controller;

  @override
  void initState() {
    super.initState();
    _controller = SplashController(vsync: this);
    _controller.startAnimations(_navigateToNextScreen);
  }

  Future<void> _navigateToNextScreen() async {
    final String nextRoute = await _controller.getNextRoute();
    if (mounted) {
      context.pushReplacementNamed(nextRoute);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      body: Center(
        child: SlideTransition(
          position: _controller.slideAnimation,
          child: AnimatedBuilder(
            animation: _controller.bounceAnimation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _controller.bounceAnimation.value),
                child: child,
              );
            },
            child: Image.asset(
              PathImages.pathLogoSplash,
              width: 0.4.sw,
              height: 0.4.sw,
            ),
          ),
        ),
      ),
    );
  }
}
