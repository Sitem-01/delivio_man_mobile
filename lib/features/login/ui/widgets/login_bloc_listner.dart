/* 
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../../core/helpers/path_images.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../logic/login_cubit.dart';
import '../../logic/login_state.dart';

class LoginBlocListener extends StatelessWidget {
  const LoginBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Success || current is Error,
      listener: (context, state) {
        state.when(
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
          success: (loginResponse) {
          print("Login successful: ${loginResponse.toString()}");
            context.pushNamed(Routes.localisationScreen);
          },
          loginError: (errorMessage) {
            setupErrorState(context,  );
          }, initial: () {  },
        );
      },
      child: const SizedBox.shrink(),
    );
  }

  void setupErrorState(BuildContext context, String errorMessage) {
    
    showDialog(
      context: context,
      builder: (context) => AppDialog(
        title: Image.asset(PathImages.pathImageWarning, height: 70, width: 70),
        content: errorMessage,
      ),
    );
  }
} */