import 'package:delivio_delivery_man/core/networking/api_constants.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:delivio_delivery_man/core/widgets/app_main_card.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_cubit.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
                            Border.all(color: ColorsManager.white, width: 3),
                      ),
                      child: ClipOval(
                        child: BlocBuilder<ProfileCubit, ProfileState>(
                          builder: (context, state) {
                            String? imageUrl;
                            if (state is Success && state.data != null) {
                              imageUrl = state.data.profileImage;
                            }
                            return imageUrl != null
                                ? Image.network(
                                    "${ApiConstants.baseUrl}$imageUrl",
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Image.asset(
                                      "assets/images/png/profil_image.png",
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : Image.asset(
                                    "assets/images/png/profil_image.png",
                                    fit: BoxFit.cover,
                                  );
                          },
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 50.h,
                    left: 50.w,
                    child: GestureDetector(
                      onTap: onProfileTap,
                      child: Container(
                        width: 25.w,
                        height: 25.h,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: ColorsManager.primaryColor,
                        ),
                        child: const Icon(
                          Icons.mode_edit_outlined,
                          color: ColorsManager.white,
                          size: 20,
                        ),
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
                child: BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    final profileCubit = context.read<ProfileCubit>();
                    String username = 'Chargement...';

                    if (state is Success && state.data != null) {
                      // Get full name from cubit's controller
                      username = profileCubit.fullNameController.text.isNotEmpty
                          ? profileCubit.fullNameController.text
                          : '${state.data.firstName ?? ''} ${state.data.lastName ?? ''}'
                              .trim();
                    } else if (state is Error) {
                      username = 'Erreur';
                    }

                    return Text(
                      username,
                      style: TextStyles.titleDescription.copyWith(
                        color: ColorsManager.primaryColorDark,
                      ),
                      overflow: TextOverflow.ellipsis,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
