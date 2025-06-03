library intl_phone_field;

import 'package:delivio_delivery_man/core/helpers/app_string.dart';
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/path_images.dart';
import 'package:delivio_delivery_man/core/helpers/regex.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:delivio_delivery_man/core/widgets/app_dialog.dart';
import 'package:delivio_delivery_man/core/widgets/app_main_button.dart';
import 'package:delivio_delivery_man/core/widgets/app_text_field.dart';
import 'package:delivio_delivery_man/core/widgets/loading_widget.dart';

import 'package:delivio_delivery_man/features/profile/logic/profile_cubit.dart';
import 'package:delivio_delivery_man/features/profile/ui/widgets/password_edit.dart';
import 'package:delivio_delivery_man/generated/l10n.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../../../core/networking/api_error_model.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/widgets/steup.dart';
import '../../logic/profile_state.dart';

class ProfileEditForm extends StatefulWidget {
  const ProfileEditForm({super.key});

  @override
  State<ProfileEditForm> createState() => _ProfileEditFormState();
}

class _ProfileEditFormState extends State<ProfileEditForm> {
  bool _hasLoadedProfile = false;

  bool isEditingName = false;
  bool isEditingEmail = false;
  bool isEditingPhone = false;

  @override
  Widget build(BuildContext context) {
    final profileCubit = context.read<ProfileCubit>();

    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        state.whenOrNull(
          loading: () => const LoadingWidget(),
          success: (data) {
            if (data.meta.code != 200) {
              showDialog(
                  context: context,
                  builder: (builder) {
                    return AppDialog(
                      title: Image.asset(
                        PathImages.pathImageWarning,
                        width: 50,
                        height: 50,
                      ),
                      content: "Une erreur est survenue. Veuillez réessayer.",
                      button: AppMainButton(
                          buttonText: "Fermer", onPressed: () => context.pop()),
                    );
                  });
            } else if (data.data == null) {
              showDialog(
                  context: context,
                  builder: (builder) {
                    return AppDialog(
                      title: Image.asset(
                        PathImages.pathImageWarning,
                        width: 50,
                        height: 50,
                      ),
                      content: "Une erreur est survenue. Veuillez réessayer.",
                      button: AppMainButton(
                          buttonText: "Fermer", onPressed: () => context.pop()),
                    );
                  });
            }
          },
          photoUpdateSuccess: (data) {
            context.pushNamed(Routes.editprofileScreen);
          },
          photoUpdateError: (error) {
            print(error);
            if (error == "Size") {
              showDialog(
                  context: context,
                  builder: (builder) {
                    return AppDialog(
                      title: Image.asset(
                        PathImages.pathImageWarning,
                        width: 50,
                        height: 50,
                      ),
                      content:
                          "La taille de l’image ne doit pas dépasser 6 Mo. Veuillez choisir une image plus légère.",
                      button: AppMainButton(
                          buttonText: "Ferme", onPressed: () => context.pop()),
                    );
                  });
            } else {
              showDialog(
                  context: context,
                  builder: (builder) {
                    return AppDialog(
                      title: Image.asset(
                        PathImages.pathImageWarning,
                        width: 50,
                        height: 50,
                      ),
                      content: "Une erreur est survenue. Veuillez réessayer.",
                      button: AppMainButton(
                          buttonText: "Fermer", onPressed: () => context.pop()),
                    );
                  });
            }
          },
          userNameUpdateSuccess: (data) {
            context.pushNamed(Routes.editprofileScreen);
          },
          userNameUpdateError: (error) {
            if (error == "Username update failed") {
              context.pushNamed(Routes.profileScreen);
              showDialog(
                  context: context,
                  builder: (builder) {
                    return AppDialog(
                      title: Image.asset(
                        PathImages.pathImageWarning,
                        width: 50,
                        height: 50,
                      ),
                      content:
                          "Le nom d’utilisateur doit contenir un prénom et un nom.",
                      button: AppMainButton(
                          buttonText: "Fermer", onPressed: () => context.pop()),
                    );
                  });
            } else {
              showDialog(
                  context: context,
                  builder: (builder) {
                    return AppDialog(
                      title: Image.asset(
                        PathImages.pathImageWarning,
                        width: 50,
                        height: 50,
                      ),
                      content: "Une erreur est survenue. Veuillez réessayer.",
                      button: AppMainButton(
                          buttonText: "Fermer", onPressed: () => context.pop()),
                    );
                  });
            }
          },
          error: (error) {
            setupError(
              context,
              error,
              error.getAllErrorMessages().contains(MessageBackEnd.jwtExpired) ? AppString.jwtInvalid  :"Une erreur est survenue. Veuillez réessayer."
                  "Une erreur est survenue. Veuillez réessayer.",
              onPressed: () {
                context.pop();
                context.pushReplacementNamed(
                  Routes.splashScreen,
                );
              },
            );
          },
        );
  


        // update username success
        /*  if (state is UserNameUpdateSuccess && state.data != null) {
          // Your existing success listener to update controllers/*  */
          profileCubit.fullNameController.text =
              '${state.data.firstName ?? ''} ${state.data.lastName ?? ''}'
                  .trim();
          profileCubit.emailController.text = state.data.email ?? '';
          profileCubit.phoneController.text = state.data.phone ?? '';
          profileCubit.profileImagePath = state.data.profileImage;
          setState(() {});
        } */
        // update username failre
        /*  else if (state is UserNameUpdateError) {

        } */

        /*  else if (state is PhotoUpdateSuccess) {
          context.pushNamed(Routes.editprofileScreen);
        }  */ /* else if (state is PhotoUpdateError) {
          if (state.error.contains("Image trop volumineuse")) {
            profileCubit.loadUserProfile();
            // ignore: avoid_types_as_parameter_names
            showDialog(
                context: context,
                builder: (builder) {
                  return AppDialog(
                    title: Image.asset(PathImages.pathImageWarning , width: 50, height: 50,),
                    content:
                        "La taille de l’image ne doit pas dépasser 6 Mo. Veuillez choisir une image plus légère.",
                        button: AppMainButton(buttonText: "Fermet", onPressed: ()=> context.pop()),
                  );
                });
            
          }
        }  */

        /*  else if (state is Error) {
            if(state.error.contains("Une erreur est survenue")) {
              showDialog(
                context: context,
                builder: (builder) {
                  return AppDialog(
                    title: Image.asset(PathImages.pathImageWarning , width: 50, height: 50,),
                    content:
                        "La taille de l’image ne doit pas dépasser 6 Mo. Veuillez choisir une image plus légère.",
                        button: AppMainButton(buttonText: "Fermet", onPressed: ()=> context.pop()),
                  );
                });
            }
        } */
      },
      builder: (context, state) {
        final profileCubit = context.read<ProfileCubit>();
        if (state is Success && state.data != null && !_hasLoadedProfile) {
          profileCubit.fullNameController.text =
              '${state.data.data.firstName ?? ''} ${state.data.data.lastName ?? ''}'
                  .trim();
          profileCubit.emailController.text = state.data.data.email ?? '';
          profileCubit.phoneController.text = state.data.data.phone ?? '';
          profileCubit.profileImagePath = state.data.data.profileImage;
          _hasLoadedProfile = true;
        }

        if (state is Loading) {
          return const Center(child: CircularProgressIndicator());
        }

        return Form(
          key: profileCubit.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Full name
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Full name", style: TextStyles.emailPassword),
                    GestureDetector(
                      onTap: () =>
                          setState(() => isEditingName = !isEditingName),
                      child: const Icon(Icons.edit_outlined,
                          size: 18, color: ColorsManager.gray),
                    ),
                  ],
                ),
              ),
              verticalSpace(7),
              AppTextFormField(
                key: ValueKey(
                    'fullName_${profileCubit.fullNameController.text}'),
                controller: profileCubit.fullNameController,
                enabled: isEditingName,
                colorEnabledBorder: ColorsManager.white,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? S.of(context).remplir_champs : null,
              ),
              verticalSpace(16),

              // Email
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(S.of(context).email, style: TextStyles.emailPassword),
                    GestureDetector(
                      onTap: () =>
                          setState(() => isEditingEmail = !isEditingEmail),
                      child: const Icon(Icons.edit_outlined,
                          size: 18, color: ColorsManager.gray),
                    ),
                  ],
                ),
              ),
              verticalSpace(7),
              AppTextFormField(
                key: ValueKey('email_${profileCubit.emailController.text}'),
                controller: profileCubit.emailController,
                colorEnabledBorder: ColorsManager.white,
                enabled: isEditingEmail,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return S.of(context).remplir_champs;
                  }
                  if (!AppRegex.isEmailValid(value)) {
                    return S.of(context).email_invalide;
                  }
                  return null;
                },
              ),
              verticalSpace(16),

              // Phone
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(S.of(context).telephone,
                        style: TextStyles.emailPassword),
                    GestureDetector(
                      onTap: () =>
                          setState(() => isEditingPhone = !isEditingPhone),
                      child: const Icon(Icons.edit_outlined,
                          size: 18, color: ColorsManager.gray),
                    ),
                  ],
                ),
              ),
              verticalSpace(7),
              IgnorePointer(
                ignoring: !isEditingPhone,
                child: Opacity(
                  opacity: isEditingPhone ? 1.0 : 0.6,
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      dialogTheme: const DialogTheme(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                      ),
                    ),
                    child: IntlPhoneField(
                      pickerDialogStyle: PickerDialogStyle(
                        listTileDivider: const Divider(
                          color: ColorsManager.gray,
                          thickness: 0,
                        ),
                        padding: const EdgeInsets.all(23),
                        searchFieldPadding: const EdgeInsets.only(top: 20),
                        searchFieldInputDecoration: const InputDecoration(
                          hintText: "Chercher",
                          suffixIcon: Icon(Icons.search_outlined,
                              color: ColorsManager.mediumGray),
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 10, horizontal: 12),
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: ColorsManager.primaryColor),
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                          border: OutlineInputBorder(
                            borderSide:
                                BorderSide(color: ColorsManager.primaryColor),
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                        ),
                        backgroundColor: ColorsManager.white,
                        countryCodeStyle:
                            const TextStyle(fontSize: 14, color: Colors.black),
                        countryNameStyle: const TextStyle(
                            fontWeight: FontWeight.w600, color: Colors.black),
                      ),
                      controller: profileCubit.phoneController,
                      initialCountryCode: profileCubit.countryCode,
                      decoration: const InputDecoration(
                        fillColor: ColorsManager.white,
                        filled: true,
                        border: OutlineInputBorder(
                            borderSide: BorderSide(color: ColorsManager.white)),
                        enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: ColorsManager.white)),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: ColorsManager.primaryColor, width: 2.0),
                        ),
                      ),
                      /* languageCode: profileCubit.languageCodeController.text, */
                      invalidNumberMessage: "invalid number",
                      validator: (value) {
                        if (value == null || value.number.isEmpty) {
                          return S.of(context).remplir_champs;
                        }
                        if (!AppRegex.isPhoneNumberValid(value.number)) {
                          return S.of(context).chiffres_uniquement;
                        }
                        return null;
                      },
                      onCountryChanged: (country) {
                        profileCubit.updateCountryCode(country.code);
                      },
                    ),
                  ),
                ),
              ),
              verticalSpace(16),

              // Password
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(S.of(context).mot_de_passe,
                        style: TextStyles.emailPassword),
                    GestureDetector(
                      onTap: () {
                        final profileCubit = context.read<ProfileCubit>();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                BlocProvider<ProfileCubit>.value(
                              value: profileCubit,
                              child: const PasswordEditWidget(),
                            ),
                          ),
                        );
                      },
                      child: const Icon(Icons.edit_outlined,
                          size: 18, color: ColorsManager.gray),
                    ),
                  ],
                ),
              ),
              verticalSpace(7),
              AppTextFormField(
                colorEnabledBorder: ColorsManager.white,
                /* controller: profileCubit.passwordController, */
                enabled: false,
                hintText: "••••••••",
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value != null && value.isNotEmpty) {
                    if (value.length < 8 ||
                        !RegExp(r'[A-Z]').hasMatch(value) ||
                        !RegExp(r'[0-9]').hasMatch(value) ||
                        !RegExp(r'[!@#$%^&*]').hasMatch(value)) {
                      return S.of(context).mdp_complexite;
                    }
                  }
                  return null;
                },
              ),
              verticalSpace(30),

              // Save changes button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AppMainButton(
                  buttonText: "Save changes",
                  onPressed: () async {
                    final profileCubit = context.read<ProfileCubit>();
                    print(profileCubit.selectedImage == null);
                    ;
                    if (profileCubit.formKey.currentState!.validate()) {
                      final currentUser = profileCubit.currentUser;
                      if (currentUser == null) return;

                      bool hasError = false;

                      // Username
                      final newUsername =
                          profileCubit.fullNameController.text.trim();
                      if (newUsername != currentUser.username) {
                        try {
                          await profileCubit.updateUsername(
                            newUsername,
                          );
                        } catch (e) {
                          hasError = true;
                        }
                      }

                      // Email
                      final newEmail = profileCubit.emailController.text.trim();
                      if (newEmail != currentUser.email) {
                        try {
                          await profileCubit.updateEmail(newEmail);
                        } catch (e) {
                          hasError = true;
                        }
                      }

                      // Phone
                      final newPhone = profileCubit.phoneController.text.trim();
                      if (newPhone != currentUser.phone) {
                        try {
                          await profileCubit.updatePhoneNumber(
                            newPhone,
                          );
                        } catch (e) {
                          hasError = true;
                        }
                      }
                      if (profileCubit.selectedImage != null) {
                        try {
                          await profileCubit.emitPhotoStates();
                        } catch (e) {
                          hasError = true;
                        }
                      }

                      if (!hasError) {
                        print("Profile updated successfully");
                        //   context.pushNamed(Routes.editprofileScreen) ;
                      }
                    }
                  },
                ),
              ),
              verticalSpace(20),

              // Log out button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: OutlinedButton(
                  onPressed: () {
                    // profileCubit.logoutUser();
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    side: const BorderSide(color: ColorsManager.primaryColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Cancel",
                    style: TextStyle(color: ColorsManager.primaryColor),
                  ),
                ),
              ),
              verticalSpace(20),
            ],
          ),
        );
      },
    );
  }

  
}
