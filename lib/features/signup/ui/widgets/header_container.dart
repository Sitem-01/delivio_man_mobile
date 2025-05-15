import 'dart:io';

import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/features/signup/logic/signup_cubit.dart';
import 'package:delivio_delivery_man/features/signup/logic/signup_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../../../generated/l10n.dart';

class HeaderContainer extends StatelessWidget {
  const HeaderContainer({Key? key, required this.onBackPressed}) : super(key: key);

  final VoidCallback onBackPressed;

  @override
  Widget build(BuildContext context) {
    final signupCubit = context.read<SignupCubit>();

    return SizedBox(
      height: 250.h,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Container(
            height: 180.h,
            decoration: BoxDecoration(
              color: ColorsManager.primaryColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(50.r),
                bottomRight: Radius.circular(50.r),
              ),
            ),
            child: Center(
              child: Image.asset(
                'assets/images/png/logo_container.png',
                color: ColorsManager.white,
                height: 80.h,
                width: 80.w,
              ),
            ),
          ),
          Positioned(
            top: 16.h,
            left: 16.w,
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: ColorsManager.white),
              onPressed: onBackPressed,
            ),
          ),
          Positioned(
            top: 140.h,
            child: GestureDetector(
              onTap: () => signupCubit.pickImage(),
              child: BlocBuilder<SignupCubit, SignupState>(
                builder: (context, state) {
                  final image = signupCubit.selectedImage;
                  return Container(
                    width: 90.w,
                    height: 90.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: ColorsManager.lightGray,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: ClipOval(
                      child: image == null
                          ? Image.asset("assets/images/png/Profil.png")
                          : Image.file(image, fit: BoxFit.cover),
                    ),
                  );
                },
              ),
            ),
          ),
          Positioned(
            top: 213.h,
            right: MediaQuery.of(context).size.width / 2 - 36,
            child: GestureDetector(
              onTap: () => signupCubit.pickImage(),
              child: Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorsManager.primaryColor,
                ),
                child: Icon(Icons.add, color: ColorsManager.white, size: 16.sp),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



