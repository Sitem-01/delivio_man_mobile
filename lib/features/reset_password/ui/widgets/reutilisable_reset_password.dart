
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../../../core/widgets/app_main_button.dart';

class ReutilisableResetPassword extends StatelessWidget {
  String pathImage;
  String title;
  String subTitle;
  String subsubTitle;
  Widget textField;
  String buttonText;
  VoidCallback onPressed;
  Color? buttonColor;
  Color? titleSubTitleColor;
  Widget? extraBottomWidget;
  String? errorMessage;

  ReutilisableResetPassword({
    super.key,
    required this.pathImage,
    required this.title,
    required this.subTitle,
    required this.textField,
    required this.buttonText,
    required this.onPressed,
    this.buttonColor,
    this.titleSubTitleColor,
    this.extraBottomWidget,
    this.subsubTitle = "",
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                pathImage,
                width: 50.w,
                height: 50.h,
              ),
              verticalSpace(20),
              Text(
                title,
                style: TextStyles.titleLogin.copyWith(
                  color: titleSubTitleColor ?? ColorsManager.white,
                ),
              ),
              verticalSpace(20),
              Text(
                subTitle,
                style: TextStyles.contentDialog.copyWith(
                  color: titleSubTitleColor ?? ColorsManager.white,
                ),
              ),
              verticalSpace(20),
              Text(subsubTitle, style: TextStyles.titleButton),
              verticalSpace(10),
              textField,
              verticalSpace(20),
              AppMainButton(
                backgroundColor: buttonColor ?? ColorsManager.primaryColorDark,
                buttonText: buttonText,
                onPressed: onPressed,
              ),
              if (errorMessage != null) ...[
                verticalSpace(10),
                Center(
                  child: Text(
                    errorMessage!,
                    style: TextStyles.ErrorMessage,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
              if (extraBottomWidget != null) ...[
                verticalSpace(10),
                Align(
                  alignment: Alignment.centerRight,
                  child: extraBottomWidget!,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
