
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/helpers/path_images.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../../../generated/l10n.dart';
import 'onboarding_screen_controller.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  late OnboardingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = OnboardingController(vsync: this);
    _controller.startAnimations();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 48.h),
            SizedBox(
              height: 380.h,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(PathImages.pathonboardingEllipse, height: 250.h),
                  AnimatedBuilder(
                    animation: _controller.animationController,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(_controller.positionAnimation.value * 1.sw, 0),
                        child: Transform.scale(
                          scale: _controller.scaleAnimation.value,
                          child: Image.asset(PathImages.pathonboardingDriver, height: 200.h),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: TextStyles.titleLogin,
                      children: [
                        TextSpan(text: "Bienvenue, "),
                        TextSpan(
                          text: "Alex !",
                          style: TextStyles.titleLogin.copyWith(color: ColorsManager.primaryColor),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Column(
                    children: [
                      Text(
                        "Prêt pour une nouvelle mission ?",
                        textAlign: TextAlign.center,
                        style: TextStyles.titleLogin.copyWith(
                          color: ColorsManager.primaryColorDark,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 3), // espace entre les deux textes
                      Text(
                        "Découvrez les commandes en attente et commencez votre livraison !",
                        textAlign: TextAlign.center,
                        style: TextStyles.titleDescription.copyWith(
                          color: ColorsManager.primaryColorDark,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 30.h),
                  SizedBox(
                    width: 200.w,
                    child: ElevatedButton(
                      onPressed: () async {
                        final nextRoute = await _controller.markOnboardingCompleted();
                        if (mounted) {
                          context.pushReplacementNamed(nextRoute);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorsManager.primaryColor,
                        padding: EdgeInsets.symmetric(vertical: 15.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Text(S.of(context).commencer, style: TextStyles.titleButton),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

}
