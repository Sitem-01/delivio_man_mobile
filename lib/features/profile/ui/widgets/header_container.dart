import 'dart:io';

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
                        border: Border.all(color: ColorsManager.white, width: 3),
                      ),
                      child: ClipOval(
                        child: BlocBuilder<ProfileCubit, ProfileState>(
                          builder: (context, state) {
                            final profileCubit = context.read<ProfileCubit>();
                            String? imageUrl = profileCubit.currentUser?.profileImage;
                            File? localFile;
                            bool isLargeImageError = false;

                            // Vérifie erreur taille image trop grande
                            if (state is PhotoUpdateError &&
                                state.apiErrorModel.meta!.message.toString().contains("Image trop volumineuse")) {
                              isLargeImageError = true;
                            } else if (state is PhotoPicked) {
                              localFile = state.file;
                            }

                            if (isLargeImageError) {
                              // Image trop volumineuse => afficher image par défaut
                              return Image.asset(
                                "assets/images/png/profil_image.png",
                                fit: BoxFit.cover,
                              );
                            } else if (localFile != null) {
                              // Image locale choisie
                              return Image.file(
                                localFile,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Image.asset(
                                  "assets/images/png/profil_image.png",
                                  fit: BoxFit.cover,
                                ),
                              );
                            } else if (imageUrl != null &&
                                imageUrl.isNotEmpty &&
                                imageUrl != "null") {
                              // Image backend
                              final fullUrl = "${ApiConstants.baseUrl}$imageUrl";
                              return Image.network(
                                fullUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Image.asset(
                                  "assets/images/png/profil_image.png",
                                  fit: BoxFit.cover,
                                ),
                              );
                            } else {
                              // Pas d'image valide => image par défaut
                              return Image.asset(
                                "assets/images/png/profil_image.png",
                                fit: BoxFit.cover,
                              );
                            }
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
              child: BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  final profileCubit = context.read<ProfileCubit>();
                  final currentUser = profileCubit.currentUser;
                  String username = 'Chargement...';

                  if (currentUser != null) {
                    final controllerText = profileCubit.fullNameController.text.trim();
                    username = controllerText.isNotEmpty
                        ? controllerText
                        : '${currentUser.firstName ?? ''} ${currentUser.lastName ?? ''}'.trim();
                  } else if (state is Error) {
                    username = 'Erreur';
                  }

                  return Text(
                    username,
                    style: TextStyles.titleDescription.copyWith(
                      color: ColorsManager.primaryColorDark,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
