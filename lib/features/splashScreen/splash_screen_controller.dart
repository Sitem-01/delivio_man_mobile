import 'dart:async';
import 'package:flutter/material.dart';


import '../../core/routing/routes.dart';
import '../../core/utils/shared_prefs_helper.dart';

class SplashController {
  final TickerProvider vsync;

  late AnimationController slideController;
  late Animation<Offset> slideAnimation;

  late AnimationController bounceController;
  late Animation<double> bounceAnimation;

  SplashController({required this.vsync}) {
    _initAnimations();
  }

  void _initAnimations() {
    slideController = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 600),
    );

    slideAnimation = Tween<Offset>(
      begin: const Offset(-2, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: slideController,
      curve: Curves.fastOutSlowIn,
    ));

    bounceController = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 800),
      reverseDuration: const Duration(milliseconds: 800),
    );

    bounceAnimation = Tween<double>(
      begin: 0,
      end: -10,
    ).animate(CurvedAnimation(
      parent: bounceController,
      curve: Curves.easeInOut,
    ));
  }

  void startAnimations(Function onComplete) {
    slideController.forward().whenComplete(() {
      bounceController.repeat(reverse: true);
      _navigateAfterDelay(onComplete);
    });
  }

  Future<void> _navigateAfterDelay(Function onComplete) async {
    await Future.delayed(const Duration(seconds: 3));

    await bounceController.reverse();
    bounceController.stop();

    onComplete();
  }

  Future<String> getNextRoute() async {
    final bool isLoggedIn = await SharedPrefsHelper.instance.isLoggedIn();
    return isLoggedIn ? Routes.homeScreen : Routes.onBoardingScreen;
  }

  void dispose() {
    slideController.dispose();
    bounceController.dispose();
  }
}
