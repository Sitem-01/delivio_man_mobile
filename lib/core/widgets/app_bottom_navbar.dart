import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/path_images.dart';
import 'package:delivio_delivery_man/core/routing/routes.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomNavigation extends StatelessWidget {
  final int? selectedIndexOverride;
  const BottomNavigation({super.key, this.selectedIndexOverride});
  @override
  Widget build(BuildContext context) {
    final currentRoute = ModalRoute.of(context)?.settings.name;

    final List<String?> routes = [
      Routes.profileScreen,
      Routes.menuScreen,
      Routes.ordersAvailableScreen,
      Routes.profitScreen,
    ];

    final List<String> icons = [
      PathImages.pathperson,
      PathImages.pathhome,
      PathImages.pathorders,
      PathImages.pathwallet,
    ];
    final selectedIndex = selectedIndexOverride ??
        routes.indexWhere((route) => route == currentRoute);
    return Container(
      width: double.infinity,
      height: 65.h,
      padding: EdgeInsets.fromLTRB(81.w, 23.h, 81.w, 23.h),
      decoration: const BoxDecoration(
        color: ColorsManager.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(15),
          bottomRight: Radius.circular(15),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x14464545),
            offset: Offset(0, -6),
            blurRadius: 30.3,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(routes.length, (index) {
          return GestureDetector(
            onTap: () {
              if (index != selectedIndex && routes[index] != null) {
                context.pushReplacementNamed(routes[index]!);
              }
            },
            child: Image.asset(
              icons[index],
              width: 25.w,
              height: 25.h,
              color: selectedIndex == index
                  ? ColorsManager.primaryColor
                  : ColorsManager.vectorNavColor,
            ),
          );
        }),
      ),
    );
  }
}
