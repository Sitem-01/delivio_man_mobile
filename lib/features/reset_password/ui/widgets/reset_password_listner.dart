import 'package:delivio_delivery_man/core/helpers/app_string.dart';
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/networking/api_error_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/path_images.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/widgets/app_dialog.dart';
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
          current is Loading || current is Success || current is Error,
      listener: (context, state) {
        state.whenOrNull(
          loading: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.primaryColor,
                ),
              ),
            );
          },
          success: (_) {
            context.pushNamed(navigateTo);
          },
          error: (errorMessage) {
            showDialog(
              context: context,
              builder: (context) => AppDialog(
                title: Image.asset(PathImages.pathImageWarning,
                    height: 70, width: 70),
                content: errorMessage
                        .getAllErrorMessages()
                        .contains(MessageBackEnd.emailInvalid)
                    ? AppString.resetPasswordErrorEmailInvalid
                    : errorMessage
                            .getAllErrorMessages()
                            .contains(MessageBackEnd.resetPasswordInvalidOtp)
                        ? AppString.resetPasswordErrorCodeInvalid
                        : errorMessage.getAllErrorMessages(),
              ),
            );
          },
        );
      },
      child: child,
    );
  }
}
