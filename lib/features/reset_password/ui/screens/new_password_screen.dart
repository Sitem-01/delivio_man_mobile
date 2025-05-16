
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/path_images.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../generated/l10n.dart';
import '../../logic/reset_password_cubit.dart';
import '../widgets/reset_password_listner.dart';
import '../widgets/reutilisable_reset_password.dart';

class NewPasswordScreen extends StatelessWidget {
const NewPasswordScreen({ Key? key }) : super(key: key);

  @override
  Widget build(BuildContext context){
    return ResetPasswordListner(
      navigateTo: Routes.loginScreen,
      child: Scaffold(
          body:ReutilisableResetPassword ( 
            titleSubTitleColor : ColorsManager.darkGray,
            pathImage: PathImages.passwordrecoverylogo, 
            title: S.of(context).reinit_mdp,
            subTitle: S.of(context).saisir_nouveau_mdp,
            textField: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              verticalSpace(30),                
              Text( S.of(context).nouveau_mdp, style: TextStyles.titleButton.copyWith(color: ColorsManager.darkGray  , fontSize: 16  )),
              verticalSpace(15),
              AppTextFormField(
                isObscureText: true,
                controller: context.read<ResetPasswordCubit>().newPasswordController,
                validator: (String? value) {
                  return null; // ou ton message d'erreur si besoin
                },
                colorEnabledBorder: ColorsManager.gray,
                backgroundColor: ColorsManager.white,
                colorFocusedBorder: ColorsManager.gray,
              ),
              verticalSpace(15),
              Text( S.of(context).saisir_nouveau_mdp, style: TextStyles.titleButton.copyWith(color: ColorsManager.darkGray , fontSize: 16),),
              verticalSpace(20),
              AppTextFormField(
                isObscureText: true,
                backgroundColor: ColorsManager.white,
                controller: context.read<ResetPasswordCubit>().confirmPasswordController,
                validator: (String? value) {
                  return null; // ou ton message d'erreur si besoin
                },
                colorEnabledBorder: ColorsManager.gray,
                
                colorFocusedBorder: ColorsManager.gray,
              ),
            ],) ,
            buttonText: S.of(context).envoyer,
            buttonColor: ColorsManager.primaryColor,            
            onPressed: () {
             validateThenNeWPassword (context);
            }),
      ),
    );
  }
  void validateThenNeWPassword(BuildContext context) {
    context.read<ResetPasswordCubit>().emitNewPasswordState();
  }
}