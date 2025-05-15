import 'dart:ffi';

import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:delivio_delivery_man/core/widgets/app_main_button.dart';
import 'package:flutter/material.dart';

class AppConfirmation extends StatelessWidget {
  String content;
  String buttonTextOne;
  String buttonTextTwo;
  TextStyle fontStyleButton;
  TextStyle fontStyleButtonTwo;
  VoidCallback? onPressedOne;
  VoidCallback? onPressedTwo;

  AppConfirmation(
      {super.key,
      this.onPressedOne,
      this.onPressedTwo,
      required this.content,
      required this.buttonTextOne,
      required this.buttonTextTwo,
      required this.fontStyleButton,
      required this.fontStyleButtonTwo});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      title: const SizedBox.shrink(),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              content,
              textAlign: TextAlign.center,
              style: TextStyles.contentDialog,
            ),
          ),
          verticalSpace(20),
          AppMainButton(
              buttonText: buttonTextOne,
              textStyle: TextStyles.titleButton,
              onPressed: () {onPressedOne ;}),
          verticalSpace(10),
          AppMainButton(
            buttonText: buttonTextTwo,
            textStyle: TextStyles.titleButton
                .copyWith(color: ColorsManager.primaryColor),
            onPressed: () {onPressedTwo ;},
            backgroundColor: ColorsManager.white,
          ),
        ],
      ),
      backgroundColor: Colors.white,
    );
  }
}
