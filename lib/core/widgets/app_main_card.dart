import 'package:delivio_delivery_man/core/helpers/path_images.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainStackContainer extends StatelessWidget {
  const MainStackContainer({
    super.key,
    this.onBackPressed,
    this.child,
  });

  final VoidCallback? onBackPressed;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          height: 222.h,
          width: 390.w,
          decoration: const BoxDecoration(
            color: ColorsManager.primaryColor,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(50),
              bottomRight: Radius.circular(50),
            ),
          ),

          child: Center(
            child: Image.asset(
              PathImages.pathLogoContainer,
              color: ColorsManager.white,
              height: 60.h,
              width: 94.w,
            ),
          ),
        ),
        if (onBackPressed != null)
      /* Positioned(
        top: 40.h,
        left: 20.w,
        child: IconButton(
          icon:const Icon(Icons.arrow_back_ios_new, color: ColorsManager.white),
          onPressed: onBackPressed,
        ),
      ), */
        // Add the child widget if provided
        if (child != null) child!,
        Positioned( top: 10.h  , left: 10.h,child: IconButton(onPressed: onBackPressed, icon: Icon(Icons.arrow_back_ios) , color: ColorsManager.white, iconSize: 30,)),

      ],
    );
  }
}