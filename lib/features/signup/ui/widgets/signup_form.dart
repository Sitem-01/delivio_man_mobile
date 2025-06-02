library intl_phone_field;

import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/regex.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/routing/routes.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:delivio_delivery_man/core/widgets/app_main_button.dart';
import 'package:delivio_delivery_man/core/widgets/app_text_field.dart';
import 'package:delivio_delivery_man/features/signup/logic/signup_cubit.dart';
import 'package:delivio_delivery_man/features/signup/ui/widgets/signup_listner.dart';
import 'package:delivio_delivery_man/generated/l10n.dart';
import 'package:delivio_delivery_man/features/language/logic/language_cubit.dart';
import 'package:delivio_delivery_man/features/language/ui/language_screen.dart';
import 'package:delivio_delivery_man/features/language/ui/language_utils.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  bool _isPasswordVisible = false;

  @override
  void initState() {
  super.initState();

  WidgetsBinding.instance.addPostFrameCallback((_) {
    final deviceLocale = Localizations.localeOf(context);
    final languageCode = deviceLocale.languageCode;
    final signupCubit = context.read<SignupCubit>();
    // Only set if controller is empty (i.e., not already selected)
      if (signupCubit.languageCodeController.text.isEmpty) {
        signupCubit.languageCodeController.text = languageCode;
        context.read<LanguageCubit>().changeLanguage(languageCode);
      }
  });
}


  @override
  Widget build(BuildContext context) {
    final signupCubit = context.read<SignupCubit>();

    return Form(
      key: signupCubit.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Full Name
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(S.of(context).nom_et_prenom,
                style: TextStyles.emailPassword),
          ),
          verticalSpace(7),
          AppTextFormField(
            controller: context.read<SignupCubit>().firstNameController,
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
            child: Text(S.of(context).email, style: TextStyles.emailPassword),
          ),
          verticalSpace(7),
          AppTextFormField(
            controller: signupCubit.emailController,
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
            child:
                Text(S.of(context).telephone, style: TextStyles.emailPassword),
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
                    borderSide: BorderSide(color: ColorsManager.primaryColor),
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: ColorsManager.primaryColor),
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
                backgroundColor: ColorsManager.white,
                countryCodeStyle:
                    const TextStyle(fontSize: 14, color: Colors.black),
                countryNameStyle: const TextStyle(
                    fontWeight: FontWeight.w600, color: Colors.black),
              ),
              controller: signupCubit.phoneController,
              initialCountryCode: 'TN',
              decoration: const InputDecoration(
                fillColor: ColorsManager.white,
                filled: true,
                border: OutlineInputBorder(
                    borderSide: BorderSide(color: ColorsManager.white)),
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: ColorsManager.white)),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: ColorsManager.primaryColor, width: 2.0),
                ),
              ),
              languageCode: signupCubit.languageCodeController.text,
              searchText: S.of(context).saisie_email,
              invalidNumberMessage: S.of(context).valider,
              validator: (value) {
                if (value == null || value.number.isEmpty) {
                  return S.of(context).remplir_champs;
                }
                if (!AppRegex.isPhoneNumberValid(value.number)) {
                  return S.of(context).chiffres_uniquement;
                }
                return null;
              },
              onChanged: (phone) {
                signupCubit.countryCodeController.text = phone.countryCode;
              },
            ),
          ),

          verticalSpace(16),

          // Language
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(S.of(context).langue_preferee,
                style: TextStyles.emailPassword),
          ),
          verticalSpace(7),
          BlocBuilder<LanguageCubit, Locale>(
            builder: (context, locale) {
              final code = signupCubit.languageCodeController.text;
              final displayedLanguage = getLanguageNameFromCode(context, code);

              return GestureDetector(
                onTap: () async {
                  final selectedLanguage = await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const LanguageScreen(),
                    ),
                  );

                  if (selectedLanguage != null && selectedLanguage is String) {
                    context
                        .read<LanguageCubit>()
                        .changeLanguage(selectedLanguage);
                    signupCubit.languageCodeController.text = selectedLanguage;
                  }
                },
                child: AppTextFormField(
                  colorEnabledBorder: ColorsManager.white,
                  controller: TextEditingController(text: displayedLanguage),
                  enabled: false,
                  suffixIcon: const Icon(Icons.arrow_forward_ios),
                  prefix: const Icon(Icons.language),
                  validator: (value) =>
                      value!.isEmpty ? S.of(context).remplir_champs : null,
                ),
              );
            },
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
            controller: signupCubit.passwordController,
            isObscureText: !_isPasswordVisible,
            enabled: true,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return S.of(context).remplir_champs;
              }
              if (value.length < 8 ||
                  !RegExp(r'[A-Z]').hasMatch(value) ||
                  !RegExp(r'[0-9]').hasMatch(value) ||
                  !RegExp(r'[!@#\\$%^&*]').hasMatch(value)) {
                return S.of(context).mdp_complexite;
              }
              return null;
            },
            suffixIcon: IconButton(
              icon: Icon(
                _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
              ),
              onPressed: () {
                setState(() {
                  _isPasswordVisible = !_isPasswordVisible;
                });
              },
            ),
          ),

          verticalSpace(30),

          AppMainButton(
            //translate the button text
            buttonText: S.of(context).connexion,
            onPressed: () {
              if (signupCubit.formKey.currentState!.validate()) {
                signupCubit.emitSignupStates();
              
              }
            },
          ),
         const  SignupBlocListener()
         
        ],
      ),
    );
  }
}
