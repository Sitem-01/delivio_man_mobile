
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theming/colors.dart';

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
  final Function(String?)  validator;
  final bool enabled;
  final InputDecoration? decoration;
  final Color? colorEnabledBorder;

  final bool? obscureText; // Renamed from isObscureText
  final VoidCallback? onObscureTextToggle; // Add this

  final Color? colorFocusedBorder;
  final TextInputType? keyboardType;
  final Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final Color? colorErrorBorder;
  final TextAlign textAlign;
  final FocusNode? focusNode;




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
    this.keyboardType,
    required this.validator,
    this.enabled = true,
    this.decoration,
    this.prefix,
    this.colorEnabledBorder,
    this.colorFocusedBorder,
    this.onChanged,
    this.inputFormatters,
    this.colorErrorBorder,
    this.textAlign = TextAlign.start,
    this.focusNode,



    this.obscureText, 
    this.onObscureTextToggle,

  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      
      controller: controller,
      focusNode: focusNode,
      textAlign: textAlign,
      decoration: InputDecoration(

        isDense: true,
        contentPadding: contentPadding ??
            EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
        focusedBorder: focusedBorder ??
            OutlineInputBorder(
              borderSide:  BorderSide(
                color:  colorFocusedBorder ?? ColorsManager.primaryColor,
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
          borderSide: BorderSide(
            color: colorErrorBorder ?? Colors.red,
            width: 1.3,
          ),
          borderRadius: BorderRadius.circular(7.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: colorErrorBorder ?? Colors.red,
            width: 1.3,
          ),
          borderRadius: BorderRadius.circular(7.0),
        ),

        hintText: hintText,
        hintStyle: hintStyle,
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


      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      onChanged: onChanged,
      enabled: enabled,
      style: inputTextStyle,


      validator: (value) {
        return validator(value);
      },
    );
  }
}