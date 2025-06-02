
import 'package:delivio_delivery_man/core/networking/api_error_model.dart';
import 'package:delivio_delivery_man/features/login/data/models/login_request.dart';
import 'package:delivio_delivery_man/features/login/data/repo/login_repo.dart';
import 'package:flutter/material.dart';
import 'package:bloc/bloc.dart';

import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo _loginRepo;
  LoginCubit(this._loginRepo) : super(const LoginState.initial());
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void emitLoginStates() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    print("Emitting loading state");
    emit(const LoginState.loading());

    try {
      final response = await _loginRepo.login(
        LoginRequest(
            email: emailController.text, password: passwordController.text),
      );

      response.when(
        success: (loginResponse) {
          emit(LoginState.success(loginResponse));
        },
        failure: (apiErrorModel) {

          emit( LoginState.loginError(apiErrorModel));
          /* Future.microtask(() {
            formKey.currentState?.validate();
          }); */
        },
      );
    } catch (e) {
      emit( LoginState.loginError(ApiErrorModel( 
        
        error: "An unexpected error occurred: ${e.toString()}",
        meta: Meta(
        
        message: "An unexpected error occurred: ${e.toString()}",
      ))));

    }
  }


}