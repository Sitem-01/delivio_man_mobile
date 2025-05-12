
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
        failure: (error) {

          emit(const LoginState.error(error: 'Mot de passe incorrect !'));
          Future.microtask(() {
            formKey.currentState?.validate();
          });
        },
      );
    } catch (e) {
      emit(const LoginState.error(error: '404'));

    }
  }


}