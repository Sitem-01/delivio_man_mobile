
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/features/signup/ui/widgets/header_container.dart';
import 'package:delivio_delivery_man/features/signup/ui/widgets/signup_form.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.backgroundColorSignupScreen,
      body: SafeArea(

        child: SingleChildScrollView(
          child: Column(
            children: [

              HeaderContainer(onBackPressed: () => context.pop()),
              verticalSpace(10),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: const SignupForm(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}