import 'package:flutter/material.dart';


import '../../../../core/routing/routes.dart';
import '../../../../core/utils/shared_prefs_helper.dart'; // Assuming you have Route constants

class OnboardingController {
  final TickerProvider vsync;
  final PageController pageController = PageController();
  int currentPage = 0;

  late AnimationController animationController;
  late Animation<double> positionAnimation;
  late Animation<double> scaleAnimation;

  final List<Map<String, String>> onboardingData = [
    {
      "title": "Commandez en un clic",
      "description": "Choisissez votre plat préféré et commandez facilement.",
    },
    {
      "title": "Livraison rapide",
      "description": "Un livreur près de chez vous prend en charge votre commande.",
    }
  ];

  OnboardingController({required this.vsync}) {
    _initAnimations();
  }

  void _initAnimations() {
    animationController = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 600),
    );

    positionAnimation = Tween<double>(begin: -0.8, end: 0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.fastOutSlowIn),
    );

    scaleAnimation = Tween<double>(begin: 0.4, end: 1.6).animate(
      CurvedAnimation(parent: animationController, curve: Curves.fastOutSlowIn),
    );
  }

  void startAnimations() {
    animationController.forward();
  }

  void onPageChanged(int index) {
    currentPage = index;
  }

  void nextPage() {
    pageController.nextPage(
      duration: const Duration(milliseconds: 500),
      curve: Curves.ease
    );
  }

  Future<String> markOnboardingCompleted() async {
    await SharedPrefsHelper.instance.setOnboardingSeen(true);
    return Routes.UserChoiceScreen;
  }

  String getSkipDestination() {
    return Routes.homeScreen;
  }

  bool isLastPage() {
    return currentPage == onboardingData.length - 1;
  }

  void dispose() {
    animationController.dispose();
    pageController.dispose();
  }
}