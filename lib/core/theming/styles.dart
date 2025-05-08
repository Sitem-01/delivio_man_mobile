
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/font_weight_helper.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TextStyles {
  static TextStyle contentDialog = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.primaryColorDark.withOpacity(0.8),
  );
  static TextStyle titleButton = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeightHelper.bold,
    color: ColorsManager.white,
  );
  static TextStyle titleRestaurantName = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeightHelper.extraBold,
    color: ColorsManager.primaryColorDark.withOpacity(0.8),
  );
   static TextStyle specialiteRestaurant = GoogleFonts.urbanist(
    fontSize: 12,
    fontWeight: FontWeightHelper.bold,
    color: ColorsManager.primaryColorDark.withOpacity(0.5),
  );
  static TextStyle deliveryAndDiscount = GoogleFonts.urbanist(
    fontSize: 12,
    fontWeight: FontWeightHelper.extraBold,
    color: ColorsManager.primaryColorDark,
  );
  static TextStyle timeEstimation = GoogleFonts.urbanist(
    fontSize: 12,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.primaryColorDark.withOpacity(0.8),
  );
  static TextStyle titleRestaurant = GoogleFonts.urbanist(
    fontSize: 16,
    fontWeight: FontWeightHelper.bold,
    color: ColorsManager.primaryColorDark,
  );
  static TextStyle titleLogin = GoogleFonts.urbanist(
    fontSize: 24,
    fontWeight: FontWeightHelper.bold,
    color: ColorsManager.primaryColorDark,
  );
  static TextStyle subTitleLogin = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeightHelper.regular,
    color: ColorsManager.primaryColorDark.withOpacity(0.5),
  );
  static TextStyle emailPassword = GoogleFonts.urbanist(
    fontSize: 12,
    fontWeight: FontWeightHelper.regular,
    color: ColorsManager.primaryColorDark.withOpacity(0.5),
  );
}