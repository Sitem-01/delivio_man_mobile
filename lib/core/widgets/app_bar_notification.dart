
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:badges/badges.dart' as badges;

import '../../features/notifcation/logic/notification_counter.dart';
import '../helpers/path_images.dart';
import '../routing/routes.dart';
import '../theming/colors.dart';
import '../theming/styles.dart';

class AppBarNotification extends StatelessWidget
    implements PreferredSizeWidget {
  const AppBarNotification({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: ColorsManager.backgroundColorSignupScreen,
      leading: IconButton(
        icon:
        const Icon(Icons.arrow_back_ios, color: ColorsManager.primaryColor),
        onPressed: () => context.pop(),
      ),
    
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 12.w),
          child: GestureDetector(
              onTap: () => context.pushNamed(Routes.notificationScreen),
              child: BlocBuilder<NotificationCounterCubit, int>(
                builder: (context, state) {
                  return badges.Badge(
                    position: badges.BadgePosition.topEnd(top: -10, end: -1),
                    showBadge: state > 0,
                    badgeContent: Padding(
                      padding: const EdgeInsets.all(1.0),
                      child: Text(
                        '$state',
                        style: TextStyles.contentTitle.copyWith(
                          color: Colors.white,
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                    child: Image.asset(PathImages.pathImageNotification,
                        width: 25, height: 25),
                  );
                },
              )),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}