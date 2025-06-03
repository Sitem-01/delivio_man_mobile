import 'package:delivio_delivery_man/core/helpers/app_string.dart';
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/widgets/loading_widget.dart';
import 'package:delivio_delivery_man/core/widgets/steup.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/routing/routes.dart';
import '../../logic/signup_cubit.dart';
import '../../logic/signup_state.dart';

class SignupBlocListener extends StatelessWidget {
  const SignupBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignupCubit, SignupState>(
      listenWhen: (previous, current) =>
          current is Loading  ||
          current is Success ||
          current is Error,
      listener: (context, state) {
        state.whenOrNull(
          loading: () {
            const LoadingWidget() ;
          },
          success: (signupResponse) {
            setupSucess(context, apiErrorModel: signupResponse, onPressed: () {
              context.pushNamed(Routes.loginScreen);
            });
          },
          error: (error) {
            setupError(context, error ,  error.getAllErrorMessages().contains(MessageBackEnd.userAlreadyExists) ? AppString.signupErrorUserAlreadyExists : error.getAllErrorMessages(),
              onPressed: () {
                context.pop();
              },
            );  
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }

  

  
}