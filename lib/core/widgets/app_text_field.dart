import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextFormField extends StatelessWidget {
  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? focusedBorder;
  final InputBorder? enabledBorder;
  final TextStyle? inputTextStyle;
  final TextStyle? hintStyle;
  final String? hintText;
  final bool? isObscureText;
  final Widget? suffixIcon;
  final Widget? prefix ;
  final Color? backgroundColor;
  final TextEditingController? controller;
  final Function(String?) validator;
  final bool enabled;
  final InputDecoration? decoration;
  final Color? colorEnabledBorder;
  final bool? obscureText; // Renamed from isObscureText
  final VoidCallback? onObscureTextToggle; // Add this


  const AppTextFormField({
    super.key,
    this.contentPadding,
    this.focusedBorder,
    this.enabledBorder,
    this.inputTextStyle,
    this.hintStyle,
     this.hintText,
    this.isObscureText,
    this.suffixIcon,
    this.backgroundColor,
    this.controller,
    required this.validator,
    this.enabled = true,
    this.decoration,
    this.prefix,
    this.colorEnabledBorder,

    this.obscureText, 
    this.onObscureTextToggle,

  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      
      controller: controller,
      decoration: InputDecoration(
        isDense: true,
        contentPadding: contentPadding ??
            EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
        focusedBorder: focusedBorder ??
            OutlineInputBorder(
              borderSide: const BorderSide(
                color:  ColorsManager.primaryColor,
                width: 1.3,
              ),
              borderRadius: BorderRadius.circular(7.0),
            ),
        enabledBorder: enabledBorder ??
            OutlineInputBorder(
              borderSide:  BorderSide(
                color: colorEnabledBorder?? ColorsManager.gray,
                width: 1.3,
              ),
              borderRadius: BorderRadius.circular(7.0),
            ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1.3,
          ),
          borderRadius: BorderRadius.circular(16.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1.3,
          ),
          borderRadius: BorderRadius.circular(16.0),
        ),
       // hintStyle: hintStyle ?? TextStyles.font14LightGrayRegular,
        hintText: hintText,
disabledBorder:
        OutlineInputBorder(
    borderSide:  BorderSide(
    color:colorEnabledBorder?? ColorsManager.gray,
    width: 1.3,
    )
        ),
        suffixIcon: suffixIcon,

prefixIcon: prefix,
        enabled: enabled,
        fillColor: backgroundColor ?? ColorsManager.white,
        filled: true,
      ),
      obscureText: obscureText ?? false,


      //style: TextStyles.font14DarkBlueMedium,
      validator: (value) {
        return validator(value);
      },
    );
  }
}