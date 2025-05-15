import 'package:delivio_delivery_man/features/orders_available/ui/widgets/orders_available.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../../../core/widgets/app_bottom_navbar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../widgets/orders_interne_widget.dart';

class OrdersInterne extends StatelessWidget {
const OrdersInterne({ Key? key }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.backgroundColorSignupScreen,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const TopBar(
                profileImageAsset: 'assets/images/png/profile.png',
                onNotificationTap: null,
              ),
              verticalSpace(20.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.h),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Hi Alex,\nles commandes vous attends !",
                    style: TextStyles.titleDescription
                        .copyWith(color: ColorsManager.primaryColorDark),
                  ),
                ),
              ),
              const OrdersInterneWidget(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BottomNavigation(selectedIndexOverride: 1),
    );
  }
}