
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:badges/badges.dart' as badges;

import '../helpers/path_images.dart';
import '../routing/routes.dart';
import '../theming/colors.dart';

class AppBarNotification extends StatelessWidget implements PreferredSizeWidget {
  Widget ? leading ;
   AppBarNotification({Key? key , this.leading}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: leading,
      backgroundColor: ColorsManager.white,
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 12.w),
          child: GestureDetector(
            onTap: () => context.pushNamed(Routes.notificationScreen),
            child: badges.Badge(
              position: badges.BadgePosition.topEnd(top: -7.h, end: -2.w),
              showBadge: true, // Tu peux utiliser une condition ici
              badgeContent: Text(
                '3', // à remplacer dynamiquement
                style: TextStyle(color: Colors.white, fontSize: 10.sp),
              ),
              badgeStyle: badges.BadgeStyle(
                badgeColor: Colors.red,
                padding: EdgeInsets.all(5),
              ),
              child: Image.asset(PathImages.pathImageNotification, width: 25, height: 25),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}