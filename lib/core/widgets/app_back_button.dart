import 'package:delivio_delivery_man/core/helpers/path_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onTap;
  final bool isWhite;

  const CustomBackButton({
    super.key,
    this.onTap,
    this.isWhite = true, // default to white
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 34.h,
      left: 35.w,
      child: GestureDetector(
        onTap: onTap ?? () => Navigator.pop(context),
        child: Image.asset(
          isWhite ? PathImages.pathBackbutton : PathImages.pathBackbuttonblack,
          width: 24.w,
          height: 24.h,
        ),
      ),
    );
  }
}
