
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/features/login/logic/login_state.dart';
import 'package:delivio_delivery_man/features/login/ui/widgets/button_dont_have_acompte.dart';
import 'package:delivio_delivery_man/features/login/ui/widgets/email_password.dart';
import 'package:delivio_delivery_man/features/login/ui/widgets/logo_title_subtitle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../../core/helpers/app_string.dart';
import '../../../../core/helpers/shared_preference_helper.dart';
import '../../../../core/widgets/steup.dart';
import '../../logic/login_cubit.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  int role = SharedPreferencesHelper().getInt('user_role') ?? 0;



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocListener<LoginCubit, LoginState>(
          listener: (context, state) async {
            if (state is Success) {
              final prefs = SharedPreferencesHelper();
              final int? role = prefs.getInt('user_role');

              if (role == 1) {
                Navigator.pushReplacementNamed(context, '/orderinternscreen');
              } else if (role == 2) {
                Navigator.pushReplacementNamed(context, '/localisationScreen');
              } else {
                // Par défaut si role est nul ou autre chose
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Rôle inconnu ou non défini")),
                );
              }
            } else if (state is Error) {
              if (state.apiErrorModel.getAllErrorMessages().contains(MessageBackEnd.invalidCredentials)) {
                setupError(context, state.apiErrorModel, AppString.loginErrorInvalidCredentials ,onPressed: () {
                  context.pop();
                });
              } else if (state.apiErrorModel.getAllErrorMessages().contains(MessageBackEnd.emailNotRegisteredOrInvalidRole)) {
                setupError(context, state.apiErrorModel , AppString.loginErrorInvalidCredentials , onPressed: () {
                  context.pop();
                });
              } else {
                // Pour les autres erreurs, on affiche un message générique
                setupError(context, state.apiErrorModel , 
                  "Une erreur s'est produite. Veuillez réessayer plus tardddddd.",
                  onPressed: () {
                    context.pop();
                  },
                );
              }
             
              
            }
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const LogoTitleSubtitle(),
                    verticalSpace(20),
                    const EmailPassword(),
                    verticalSpace(20),
                    ButtonDontHaveAcompte(
                      onPressed: () => validateThenLogin(context),
                      role: role,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void validateThenLogin(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      context.read<LoginCubit>().emitLoginStates();
    }
  }
}