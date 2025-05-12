
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/features/login/logic/login_state.dart';
import 'package:delivio_delivery_man/features/login/ui/widgets/button_dont_have_acompte.dart';
import 'package:delivio_delivery_man/features/login/ui/widgets/email_password.dart';
import 'package:delivio_delivery_man/features/login/ui/widgets/logo_title_subtitle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../logic/login_cubit.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocListener<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is Success) {
              Navigator.pushReplacementNamed(context, '/localisationScreen');
            } else if (state is Error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error)),
              );
              //context.read<LoginCubit>().resetState(); // Reset state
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