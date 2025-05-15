import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:delivio_delivery_man/core/helpers/path_images.dart';

class TopBar extends StatelessWidget {
  final String profileImageAsset;
  final VoidCallback? onNotificationTap;

  const TopBar({
    super.key,
    required this.profileImageAsset,
    this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100.h, // Enough height to fit top: 48px
      child: Stack(
        children: [
          // Profile Picture
          Positioned(
            top: 34.h,
            left: 34.w,
            child: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage(profileImageAsset),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // Notification Icon with Badge
          Positioned(
            top: 48.h,
            right: 40.w,
            child: GestureDetector(
              onTap: onNotificationTap,
              child: badges.Badge(
                position: badges.BadgePosition.topEnd(top: -7.h, end: -10.w),
                showBadge: true,
                badgeContent: Text(
                  '3',
                  style: TextStyle(color: Colors.white, fontSize: 10.sp),
                ),
                badgeStyle: const badges.BadgeStyle(
                  badgeColor: ColorsManager.errorColor,
                  padding: EdgeInsets.all(5),
                ),
                child: Image.asset(
                  PathImages.pathImageNotification,
                  width: 15.999720573425293.w,
                  height: 18.h,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
