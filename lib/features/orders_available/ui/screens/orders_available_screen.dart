

import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:delivio_delivery_man/core/widgets/app_top_bar.dart';
import 'package:delivio_delivery_man/features/orders_available/ui/widgets/orders_available.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:delivio_delivery_man/core/widgets/app_bottom_navbar.dart';

import '../../../../core/helpers/path_images.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/widgets/app_bar_notification.dart';

class OrdersAvailableScreen extends StatelessWidget {
  const OrdersAvailableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.backgroundColorSignupScreen,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
               AppBarNotification(
               ) ,
              verticalSpace(20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.h),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "les commandes vous attends !",
                    style: TextStyles.titleDescription
                        .copyWith(color: ColorsManager.primaryColorDark),
                  ),
                ),
              ),
              const OrdersApp(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomNavigation(selectedIndexOverride: 1),
    );
  }
}
