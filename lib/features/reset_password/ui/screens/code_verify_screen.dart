import 'dart:async';


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/path_images.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../../../generated/l10n.dart';
import '../../logic/reset_password_cubit.dart';
import '../widgets/reset_password_listner.dart';
import '../widgets/reutilisable_reset_password.dart';
import '../widgets/verification_code.dart';

class CodeVerifyScreen extends StatefulWidget {

  const CodeVerifyScreen({super.key ,});

  @override
  State<CodeVerifyScreen> createState() => _CodeVerifyScreenState();
}

class _CodeVerifyScreenState extends State<CodeVerifyScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _errorMessage;
  Timer? _uiUpdateTimer;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();

    // Add a periodic timer to refresh the UI for cooldown
    _uiUpdateTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _uiUpdateTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ResetPasswordCubit>();
    final isInCooldown = cubit.isInCooldown;

    return ResetPasswordListner(
      navigateTo: Routes.updatePasswordScreen,
      child: Scaffold(
        backgroundColor: ColorsManager.primaryColor,
        body: Form(
          key: _formKey,
          child: ReutilisableResetPassword(
            pathImage: PathImages.passwordkey,
            title: S.of(context).reinit_mdp,
            subTitle: S.of(context).code_verification,
            textField: _buildVerificationInput(cubit),
            buttonText: S.of(context).envoyer,
            buttonColor: isInCooldown
                ? ColorsManager.primaryColorDark.withOpacity(0.5)
                : ColorsManager.primaryColorDark,
            onPressed: () {
              if (!isInCooldown) {
                _validateAndSubmit(cubit);
              }
            },
            extraBottomWidget: _buildBottomWidget(cubit),
            errorMessage: _errorMessage,
          ),
        ),
      ),
    );
  }

  Widget _buildVerificationInput(ResetPasswordCubit cubit) {
    return VerificationCodeInput(
      controllers: [
        cubit.codeOneController,
        cubit.codeTwoController,
        cubit.codeThreeController,
        cubit.codeFourController,
        cubit.codeFiveController,
        cubit.codeSixController,
      ],
      hasError: _hasError,
    );
  }

  Widget _buildBottomWidget(ResetPasswordCubit cubit) {
    final isInCooldown = cubit.isInCooldown;
    final cooldownSeconds = cubit.cooldownSeconds;

    if (isInCooldown) {
      return Text(
        'Veuillez patienter $cooldownSeconds secondes pour pouvoir renvoyer un nouveau code de validation.',
        style: TextStyles.titleButton.copyWith(
          color: ColorsManager.white.withOpacity(0.8),
          fontSize: 14,
        ),
        textAlign: TextAlign.center,
      );
    }

    return TextButton(
      onPressed: () {
        cubit.resendVerificationCode();
        setState(() {
          _hasError = false;
          _errorMessage = null;
        });
      },
      child: Text(
        S.of(context).renvoyer_code,
        style: TextStyles.titleButton.copyWith(
          color: ColorsManager.white,
        ),
      ),
    );
  }

  void _validateAndSubmit(ResetPasswordCubit cubit) {
    final allControllers = [
      cubit.codeOneController,
      cubit.codeTwoController,
      cubit.codeThreeController,
      cubit.codeFourController,
      cubit.codeFiveController,
      cubit.codeSixController,
    ];

    final isValid =
    allControllers.every((controller) => controller.text.isNotEmpty);

    setState(() {
      _hasError = !isValid;
      _errorMessage = isValid ? null : S.of(context).code_invalide;
    });

    if (isValid) {
      cubit.emitVerifyCodeState();
    }
  }
}
