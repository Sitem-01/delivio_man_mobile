library intl_phone_field;

import 'package:delivio_delivery_man/core/helpers/regex.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:delivio_delivery_man/core/widgets/app_main_button.dart';
import 'package:delivio_delivery_man/core/widgets/app_text_field.dart';
import 'package:delivio_delivery_man/features/language/logic/language_cubit.dart';
import 'package:delivio_delivery_man/features/language/ui/language_screen.dart';
import 'package:delivio_delivery_man/features/language/ui/language_utils.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_cubit.dart';
import 'package:delivio_delivery_man/generated/l10n.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../logic/profile_state.dart';

class ProfileEditForm extends StatefulWidget {
  const ProfileEditForm({super.key});

  @override
  State<ProfileEditForm> createState() => _ProfileEditFormState();
}

class _ProfileEditFormState extends State<ProfileEditForm> {
  bool _isPasswordVisible = false;
  bool _hasLoadedProfile = false;

  @override
  Widget build(BuildContext context) {
    final profileCubit = context.read<ProfileCubit>();

    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is Success && state.data != null) {
          print("Données reçues : ${state.data.UserData}");
          profileCubit.firstNameController.text = state.data.firstName ?? '';
          profileCubit.lastNameController.text = state.data.lastName ?? '';
          profileCubit.emailController.text = state.data.email ?? '';
          profileCubit.phoneController.text = state.data.phone ?? '';
          profileCubit.profileImagePath = state.data.profileImage;
          setState(() {}); // Forcer le rafraîchissement
        } else if (state is Error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
        }
      },
      builder: (context, state) {
        // Modification : Ajout d'une vérification explicite dans le builder pour synchroniser les contrôleurs
        if (state is Success && state.data != null && !_hasLoadedProfile) {
          // Commentaire : Synchronisation initiale des contrôleurs uniquement si le profil n'a pas encore été chargé
          profileCubit.firstNameController.text = state.data.firstName ?? '';
          profileCubit.lastNameController.text = state.data.lastName ?? '';
          profileCubit.emailController.text = state.data.email ?? '';
          profileCubit.phoneController.text = state.data.phone ?? '';
          profileCubit.profileImagePath = state.data.profileImage;
          _hasLoadedProfile =
              true; // Commentaire : Marquer le profil comme chargé pour éviter des réinitialisations inutiles
        }

        if (state is Loading) {
          return const Center(child: CircularProgressIndicator());
        }

        return Form(
          key: profileCubit.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // First name
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text("prenom", style: TextStyles.emailPassword),
              ),
              verticalSpace(7),
              AppTextFormField(
                // Modification : Ajout d'une clé pour forcer la reconstruction si la valeur change
                key: ValueKey(
                    'firstName_${profileCubit.firstNameController.text}'),
                controller: profileCubit.firstNameController,
                enabled: true,
                colorEnabledBorder: ColorsManager.white,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? S.of(context).remplir_champs : null,
              ),
              verticalSpace(16),

              // Last name
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text("nom", style: TextStyles.emailPassword),
              ),
              verticalSpace(7),
              AppTextFormField(
                // Modification : Ajout d'une clé pour forcer la reconstruction si la valeur change
                key: ValueKey(
                    'lastName_${profileCubit.lastNameController.text}'),
                controller: profileCubit.lastNameController,
                enabled: true,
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
                padding: const EdgeInsets.only(left: 20),
                child:
                    Text(S.of(context).email, style: TextStyles.emailPassword),
              ),
              verticalSpace(7),
              AppTextFormField(
                // Modification : Ajout d'une clé pour forcer la reconstruction si la valeur change
                key: ValueKey('email_${profileCubit.emailController.text}'),
                controller: profileCubit.emailController,
                colorEnabledBorder: ColorsManager.white,
                enabled: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return S.of(context).remplir_champs;
                  }
                  final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                  if (!emailRegex.hasMatch(value)) {
                    return S.of(context).email_invalide;
                  }
                  return null;
                },
              ),
              verticalSpace(16),

              // Phone
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(S.of(context).telephone,
                    style: TextStyles.emailPassword),
              ),
              verticalSpace(7),
              Theme(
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
                      contentPadding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 12),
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
                  languageCode: profileCubit.languageCodeController.text,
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
              verticalSpace(16),

              // Password
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(S.of(context).mot_de_passe,
                    style: TextStyles.emailPassword),
              ),
              verticalSpace(7),
              AppTextFormField(
                colorEnabledBorder: ColorsManager.white,
                controller: profileCubit.passwordController,
                isObscureText: !_isPasswordVisible,
                enabled: true,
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
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                ),
              ),
              verticalSpace(16),

              // Profile Image
              Center(
                child: GestureDetector(
                  onTap: () {
                    // profileCubit.pickAndUpdateProfileImage();
                  },
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: ColorsManager.lightGray,
                        backgroundImage: profileCubit.profileImagePath != null
                            ? NetworkImage(
                                'https://52b5-2c0f-f698-c142-c7e2-89ac-405b-5c44-a955.ngrok-free.app${profileCubit.profileImagePath}')
                            : null,
                        child: profileCubit.profileImagePath == null
                            ? const Icon(Icons.person,
                                size: 40, color: ColorsManager.mediumGray)
                            : null,
                      ),
                      verticalSpace(8),
                      const Text(
                        "modifier photo de profil",
                        style: TextStyle(
                          color: ColorsManager.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              verticalSpace(30),

              // Save changes button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AppMainButton(
                  buttonText: "sauvegarder",
                  onPressed: () {
                    if (profileCubit.formKey.currentState!.validate()) {
                      //profileCubit.updateUserProfile();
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
                    /* Navigator.of(context).pushNamedAndRemoveUntil(
                      Routes.loginScreen,
                      (route) => false,
                    ); */
                  },
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    side: const BorderSide(color: ColorsManager.primaryColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "deconnexion",
                    style: TextStyle(color: ColorsManager.primaryColor),
                  ),
                ),
              ),
              verticalSpace(20),

              // Delete account button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextButton(
                  onPressed: () {
                    _showDeleteAccountConfirmationDialog(context);
                  },
                  style: TextButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    foregroundColor: Colors.red,
                  ),
                  child: const Text(
                    "supprimer le compte",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDeleteAccountConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("supprimer le compte"),
          content: const Text("confirmer la suppression de votre compte ?"),
          actions: <Widget>[
            TextButton(
              child: const Text("annuler"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text(
                "supprimer",
                style: TextStyle(color: Colors.red),
              ),
              onPressed: () {
                context.read<ProfileCubit>();
                //profileCubit.deleteAccount();
                /* Navigator.of(context).pushNamedAndRemoveUntil(
                  Routes.loginScreen,
                  (route) => false,
                ); */
              },
            ),
          ],
        );
      },
    );
  }
}
