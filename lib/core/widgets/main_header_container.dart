import 'package:delivio_delivery_man/core/widgets/app_main_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../helpers/spacing.dart';
import '../networking/api_constants.dart';
import '../theming/colors.dart';
import '../theming/styles.dart';

class MainHeaderContainer extends StatelessWidget {
  const MainHeaderContainer({
    super.key,
    this.onBackPressed,
    this.onProfileTap,
  });

  final VoidCallback? onBackPressed;
  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    return MainStackContainer(
      onBackPressed: onBackPressed,
      child: SizedBox(
        width: double.infinity,
        height: 280.h,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              top: 180.h,
              left: 36.w,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  GestureDetector(
                    onTap: onProfileTap,
                    child: Container(
                      width: 75.w,
                      height: 75.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ColorsManager.white,
                        border:
                        Border.all(color: ColorsManager.white, width: 1),
                      ),
                      child: ClipOval(
                        child:
                          Image.asset(
                              "assets/images/png/profil_image.png",
                              fit: BoxFit.cover,
                            )
                          ,

                      ),
                    ),
                  ),

                ],
              ),
            ),
            Positioned(
              top: 260.h,
              left: 28.w,
              child: Container(
                width: 96.w,
                height: 24.h,
                alignment: Alignment.center,
                child:
                     Text(
                      "Alex Fox",
                      style: TextStyles.titleDescription.copyWith(
                        color: ColorsManager.primaryColorDark,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                ),

            ),

          ],
        ),
      ),


    );

  }
}