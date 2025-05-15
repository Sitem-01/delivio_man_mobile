
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/path_images.dart';
import '../../../../core/helpers/regex.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../generated/l10n.dart';
import '../../logic/reset_password_cubit.dart';
import '../widgets/reset_password_listner.dart';
import '../widgets/reutilisable_reset_password.dart';

class SendEmailScreen extends StatefulWidget {
  const SendEmailScreen({super.key});

  @override
  State<SendEmailScreen> createState() => _SendEmailScreenState();
}

class _SendEmailScreenState extends State<SendEmailScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return ResetPasswordListner(
      navigateTo: Routes.codeVerifyScreen,
      child: Scaffold(
        backgroundColor: ColorsManager.primaryColor,
        body: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ReutilisableResetPassword(
                  pathImage: PathImages.passwordrecoverylogo,
                  title: S.of(context).reinit_mdp,
                  subTitle: S.of(context).saisie_email,
                  subsubTitle: S.of(context).adresse_email,
                  textField: AppTextFormField(
                    keyboardType: TextInputType.emailAddress,
                    hintText: S.of(context).email,
                    hintStyle: TextStyles.titleFiltrageRest
                        .copyWith(color: ColorsManager.white),
                    controller:
                    context.read<ResetPasswordCubit>().emailController,
                    validator: (String? value) {
                      if (value == null || value.isEmpty) {
                        return S.of(context).email_obligatoire;
                      }

                      if (!AppRegex.isEmailValid(value)) {
                        return S.of(context).email_invalide;
                      }

                      return null;
                    },
                    colorEnabledBorder: ColorsManager.white,
                    backgroundColor: ColorsManager.primaryColor,
                    colorFocusedBorder: ColorsManager.white,
                    inputTextStyle: TextStyles.titleButton,
                  ),
                  buttonText: S.of(context).envoyer,
                  onPressed: () {
                    if (_formKey.currentState?.validate() ?? false) {
                      context.read<ResetPasswordCubit>().emitSendEmailState();
                    }
                  }),
              verticalSpace(20),
            ],
          ),
        ),
      ),
    );
  }
}
