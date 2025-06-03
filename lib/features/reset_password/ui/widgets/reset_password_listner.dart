import 'package:delivio_delivery_man/core/helpers/app_string.dart';
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/networking/api_error_model.dart';
import 'package:delivio_delivery_man/core/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/path_images.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../../../core/widgets/app_main_button.dart';
import '../../../../core/widgets/steup.dart';
import '../../logic/reset_password_cubit.dart';
import '../../logic/reset_password_state.dart';

class ResetPasswordListner extends StatelessWidget {
  final Widget child;
  final String navigateTo;

  const ResetPasswordListner(
      {Key? key, required this.child, required this.navigateTo})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<ResetPasswordCubit, ResetPasswordState>(
      listenWhen: (previous, current) =>
          current is Loading ||
          current is Success ||
          current is ResendSuccess ||
          current is Error,
      listener: (context, state) {
        state.whenOrNull(
          loading: () {
            const LoadingWidget();
          },
          success: (_) {
            context.pushNamed(navigateTo);
          },
          resendSuccess: (_) {
            showDialog(
              context: context,
              builder: (context) => AppDialog(
                title: Image.asset(PathImages.pathImageWarning,
                    height: 70, width: 70),
                content: 'Le code OTP a été envoyé avec succès.',
                button: AppMainButton(
                  buttonText: "Fermer",
                  onPressed: () {
                    Navigator.of(context)
                        .pop(); // ou context.pop() si tu utilises GoRouter
                  },
                ),
              ),
            );
          },
          error: (errorMessage) {
            setupError(
                context, errorMessage, errorMessage
                        .getAllErrorMessages()
                        .contains(MessageBackEnd.emailInvalid)
                    ? AppString.resetPasswordErrorEmailInvalid
                    : errorMessage
                            .getAllErrorMessages()
                            .contains(MessageBackEnd.resetPasswordInvalidOtp)
                        ? AppString.resetPasswordErrorCodeInvalid
                        : errorMessage.getAllErrorMessages(),
                onPressed: () {
              context.pop();
            });
           
          },
        );
      },
      child: child,
    );
  }
}
