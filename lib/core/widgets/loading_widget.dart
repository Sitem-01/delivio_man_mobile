
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../theming/colors.dart';


class LoadingWidget extends StatelessWidget {
  const LoadingWidget({ super.key });

  @override
  Widget build(BuildContext context){
    return Center(
        child: LoadingAnimationWidget.threeArchedCircle(
          color: ColorsManager.primaryColor,
          size: 40.sp,
        ));
  }
}