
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
    required this.onBackPressed,
    required this.onProfileTap,
  });

  final VoidCallback onBackPressed;
  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return MainStackContainer(
      onBackPressed: onBackPressed,
      child: SizedBox(
        width: double.infinity,
        height: 320.h,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              top: 180.h,
              left: 157.w,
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
                        border: Border.all(color: ColorsManager.white, width: 3),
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
                              imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Image.asset(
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
              top: 271.h,
              left: 150.w,
              child: Container(
                width: 96.w,
                height: 24.h,
                alignment: Alignment.center,
                child: BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    String username = 'Chargement...'; // Modification : Valeur par défaut modifiée pour plus de clarté
                    if (state is Success && state.data != null) {
                      username = '${state.data.firstName ?? ''} ${state.data.lastName ?? ''}';
                    }
                    // Modification : Ajout de la gestion de l'état Error pour une meilleure expérience utilisateur
                    else if (state is Error) {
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