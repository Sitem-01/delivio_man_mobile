
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/regex.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/styles.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../generated/l10n.dart';
import '../../logic/login_cubit.dart';
import '../../logic/login_state.dart';


class EmailPassword extends StatefulWidget {
  const EmailPassword({Key? key}) : super(key: key);

  @override
  _EmailPasswordState createState() => _EmailPasswordState();
}

class _EmailPasswordState extends State<EmailPassword> {
  bool _isPasswordVisible = false;
  String? _errorMessage;



  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        final cubit = context.read<LoginCubit>();

        final String? errorMessage = state.maybeWhen(
          loginError: (error) => error.getAllErrorMessages(),
          orElse: () => null,
        );

        return Form(
            key: cubit.formKey,
            autovalidateMode: AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(S.of(context).email_tel, style: TextStyles.emailPassword),
                verticalSpace(7),
                AppTextFormField(

                  isObscureText : false ,
                  controller: context.read<LoginCubit>().emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.of(context).email_obligatoire;
                    } else if (!AppRegex.isEmailValid(value)) {
                      return S.of(context).email_invalide;
                    }
                    return null;
                  },


                ),
                verticalSpace(20),
                Text(S.of(context).mot_de_passe, style: TextStyles.emailPassword),
                verticalSpace(7),

                AppTextFormField(

                  controller: context.read<LoginCubit>().passwordController,
                  isObscureText: !_isPasswordVisible,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    color: Colors.black.withOpacity(0.5),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return S.of(context).mdp_obligatoire;
                    } else if (_errorMessage != null) {
                      return _errorMessage;
                    }
                    return null;
                  },

                ),
                verticalSpace(7),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    child: Text(S.of(context).mdp_oublie,
                        style: TextStyles.emailPassword),
                    onPressed: () {
                      context.pushNamed(Routes.sendEmaiScreen);
                     // Navigator.pushNamed(context, '/passwordRecoveryScreen');
                    },
                  ),
                ),
              ],
            ));
      },
    );
  }

  String? _emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return S.of(context).email_obligatoire;
    } else if (!AppRegex.isEmailValid(value)) {
      return S.of(context).email_invalide;
    }
    return null;
  }
}

class _PasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String? errorMessage;

  const _PasswordField({
    required this.controller,
    this.errorMessage,
  });

  @override
  _PasswordFieldState createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<_PasswordField> {
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      controller: widget.controller,
      isObscureText: !_isPasswordVisible,
      suffixIcon: IconButton(
        icon: Icon(
          _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
        ),
        color: Colors.black.withOpacity(0.5),
        onPressed: () {
          setState(() {
            _isPasswordVisible = !_isPasswordVisible;
          });
        },
      ),
      validator: (value) => _passwordValidator(value, widget.errorMessage),
    );
  }

  String? _passwordValidator(String? value, String? errorMessage) {
    if (value == null || value.isEmpty) {
      return S.of(context).mdp_obligatoire;
    } else if (errorMessage != null) {
      return errorMessage;
    }
    return null;
  }
}
