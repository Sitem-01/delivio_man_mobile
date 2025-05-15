
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';
import 'font_weight_helper.dart';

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
  static TextStyle titleDescriptionProduct = GoogleFonts.urbanist(
    fontSize: 22,
    fontWeight: FontWeightHelper.bold,
  );
  static TextStyle PriceDescriptionMenu = GoogleFonts.urbanist(
    fontSize: 15,
    fontWeight: FontWeightHelper.bold,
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
  static TextStyle restaurantAdresse = GoogleFonts.urbanist(
    fontSize: 12,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.primaryColorDark.withOpacity(0.5),
  );
  static TextStyle deliveryTime = GoogleFonts.urbanist(
    fontSize: 12,
    fontWeight: FontWeightHelper.semiBold,
    color: ColorsManager.primaryColorDark,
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
  static TextStyle titleDescription = GoogleFonts.urbanist(
    fontSize: 20,
    fontWeight: FontWeightHelper.bold,
    color: const Color(0xFFFFB609),
  );
  static TextStyle noAccount = GoogleFonts.urbanist(
    fontSize: 10,
    fontWeight: FontWeightHelper.regular,
    color: ColorsManager.primaryColorDark.withOpacity(0.7),
  );
  static TextStyle createAccount = GoogleFonts.dmSans(
    fontSize: 10,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.primaryColorDark,
  );
  static TextStyle titleFiltrageRest = GoogleFonts.urbanist(
    fontSize: 12,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.mediumGray,
  );
  static TextStyle adressRestaurantscreen = GoogleFonts.urbanist(
    fontSize: 15,
    fontWeight: FontWeightHelper.extraBold,
    color: ColorsManager.white,
  );
  static TextStyle titleLocalisationscreen = GoogleFonts.urbanist(
    fontSize: 15,
    fontWeight: FontWeightHelper.extraBold,
    color: ColorsManager.white,
  );
  static TextStyle subTitleLocalisationscreen = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeightHelper.extraBold,
    color: ColorsManager.white,
  );
  static TextStyle ErrorMessage = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeightHelper.bold,
    color: ColorsManager.errorColor,
  );

  static TextStyle contentTitle = GoogleFonts.urbanist(
    fontSize: 20,
    fontWeight: FontWeightHelper.doubleExtraBold,
    color: ColorsManager.white,
  );
  static TextStyle radioTitle = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.radioGrey,
  );
  static TextStyle titleButtonRec = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeightHelper.semiBold,
    color: ColorsManager.primaryColorDark.withOpacity(0.8),
  );
  static TextStyle profileBar = GoogleFonts.urbanist(
    fontSize: 15,
    fontWeight: FontWeightHelper.bold,
    color: ColorsManager.primaryColorDark.withOpacity(0.8),
  );
  static TextStyle commandeDate = GoogleFonts.urbanist(
    fontSize: 10,
    fontWeight: FontWeightHelper.semiBold,
    color: ColorsManager.primaryColorDark.withOpacity(0.8),
  );
  static TextStyle commandeStatut = GoogleFonts.urbanist(
    fontSize: 12,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.deliveredcolortext,
  );
  static TextStyle commandeEncours = GoogleFonts.urbanist(
    fontSize: 12,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.statutCommandeEncours,
  );

  static TextStyle signaler = GoogleFonts.urbanist(
    fontSize: 10,
    fontWeight: FontWeightHelper.semiBold,
    color: ColorsManager.primaryColorDark.withOpacity(0.4),
  );
  static TextStyle deliveryPerson = GoogleFonts.poppins(
    fontSize: 13,
    fontWeight: FontWeightHelper.semiBold,
    color: ColorsManager.deliveryPersonColor,
  );
  static TextStyle plusTard = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeightHelper.semiBold,
    color: ColorsManager.statutCommandeEncours,
  );

  static TextStyle priceCartText = GoogleFonts.urbanist(
    fontSize: 16,
    fontWeight: FontWeightHelper.bold,
    color: ColorsManager.mediumGray,
  );
  static TextStyle priceCart = GoogleFonts.urbanist(
    fontSize: 16,
    fontWeight: FontWeightHelper.bold,
    color: ColorsManager.primaryColorDark,
  );
  static TextStyle productNameCart = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.primaryColorDark.withOpacity(0.8),
  );

  static TextStyle titleNotification = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.primaryColorDark.withOpacity(0.8),
  );
  static TextStyle subtitleNotification = GoogleFonts.urbanist(
    fontSize: 12,
    fontWeight: FontWeightHelper.regular,
    color: ColorsManager.primaryColorDark.withOpacity(0.5),
  );
  static TextStyle timeNotification = GoogleFonts.urbanist(
    fontSize: 12,
    fontWeight: FontWeightHelper.regular,
    color: ColorsManager.primaryColorDark.withOpacity(0.3),
  );
}

  static TextStyle titleOrderDetails = GoogleFonts.urbanist(
    fontSize: 20,
    fontWeight: FontWeightHelper.bold,
    color: ColorsManager.primaryColorDark,
  );
  static TextStyle orderDetails = GoogleFonts.urbanist(
    fontSize: 20,
    fontWeight: FontWeightHelper.bold,
    color: ColorsManager.primaryColorDark,
  );
  static TextStyle orderDetailsLabel = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeightHelper.bold,
    color: ColorsManager.primaryColorDark,
  );
   static TextStyle orderDetailsValue = GoogleFonts.urbanist(
    fontSize: 14,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.primaryColorDark,
  );
  static TextStyle createdAtOrdersIntern = GoogleFonts.urbanist(
    fontSize: 12,
    fontWeight: FontWeightHelper.medium,
    color: ColorsManager.primaryColor,
  );
}
