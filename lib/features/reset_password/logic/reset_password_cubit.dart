import 'dart:async';

import 'package:delivio_delivery_man/core/networking/api_error_model.dart';
import 'package:delivio_delivery_man/core/utils/shared_prefs_helper.dart';
import 'package:delivio_delivery_man/features/reset_password/logic/reset_password_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/shared_preference_helper.dart';
import '../data/check_email_request.dart';
import '../data/code_verification_request.dart';
import '../data/new_password_request.dart';
import '../data/repo/reset_password_repo.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final ResetPasswordRepo _resetPasswordRepo;
  ResetPasswordCubit(this._resetPasswordRepo)
      : super(const ResetPasswordState.initial());

  TextEditingController emailController = TextEditingController();
  TextEditingController codeOneController = TextEditingController();
  TextEditingController codeTwoController = TextEditingController();
  TextEditingController codeThreeController = TextEditingController();
  TextEditingController codeFourController = TextEditingController();
  TextEditingController codeFiveController = TextEditingController();
  TextEditingController codeSixController = TextEditingController();
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  int _resendCount = 0;
  int _cooldownSeconds = 0;
  Timer? _cooldownTimer;

  static const int maxResendCount = 5;
  static const int cooldownDuration = 60;

  bool get isInCooldown => _cooldownSeconds > 0;
  int get cooldownSeconds => _cooldownSeconds;
  int get resendCount => _resendCount;
  int get remainingResends => maxResendCount - _resendCount;

  String? email; // nullable

  void emitSendEmailState() async {
    emit(const ResetPasswordState.loading());
    try {
      final response = await _resetPasswordRepo.sendEmailRepo(
        CheckEmailRequest(
          email: emailController.text,
        ),
      );

      response.when(
        success: (checkEmailResponse)  async{

          await SharedPreferencesHelper()
              .setString('email', emailController.text);
          // store email
          emit(ResetPasswordState.success(checkEmailResponse));
        },
        failure: (error) {
          emit(ResetPasswordState.error(error));
        },
      );
    } catch (e) {
      emit(ResetPasswordState.error(ApiErrorModel(
        error: 'Error occurred: $e',
        meta: Meta(message: 'Error occurred: $e'),
      )));
    }
  }

  void emitVerifyCodeState() async {
    emit(const ResetPasswordState.loading());



    try {
      final code = codeOneController.text +
          codeTwoController.text +
          codeThreeController.text +
          codeFourController.text +
          codeFiveController.text +
          codeSixController.text;

      final response = await _resetPasswordRepo.codeVerificationRepo(
        CodeVerificationRequest(
          otp: code,
          email: SharedPreferencesHelper().getString('email').toString(),
        ),
      );

      response.when(
        success: (codeVerificationResponse)  async{

          emit(ResetPasswordState.success(codeVerificationResponse));

        },
        failure: (error) {
          emit(ResetPasswordState.error(error));
        },
      );
    } catch (e) {
      emit(ResetPasswordState.error(ApiErrorModel(
        error: 'Error occurred: $e',
        meta: Meta(message: 'Error occurred: $e'),
      )));
    }
  }

  void emitNewPasswordState() async {
    emit(const ResetPasswordState.loading());
    try {
      final response = await _resetPasswordRepo.newPasswordRepo(
        NewPasswordRequest(
          password: newPasswordController.text,
          email: SharedPreferencesHelper().getString('email').toString(),
        ),
      );

      response.when(
        success: (newPasswordResponse) {
          emit(ResetPasswordState.success(newPasswordResponse));
        },
        failure: (error) {
          emit(ResetPasswordState.error(error));
        },
      );
    } catch (e) {
      emit(ResetPasswordState.error(ApiErrorModel(
        error: 'Error occurred: $e',
        meta: Meta(message: 'Error occurred: $e'),
      )));  
    }
  }

  void resendVerificationCode() async {
    if (isInCooldown) {
      emit( ResetPasswordState.error(
          ApiErrorModel(
          error: 'Please wait before resending the code.',
          meta: Meta(message: 'Please wait before resending the code.'),
        ),
      ));
      return;
    }

    _resendCount++;

    if (_resendCount >= maxResendCount) {
      startCooldown();
    }

    emit(const ResetPasswordState.loading());
    try {
      final response = await _resetPasswordRepo.sendEmailRepo(
        CheckEmailRequest(
          email: SharedPreferencesHelper().getString('email').toString()
              ,
        ),
      );

      response.when(
      
        success: (checkEmailResponse) {
           print("Resend success: $checkEmailResponse");
          emit(ResetPasswordState.resendSuccess(checkEmailResponse));
        },
        failure: (error) {
          emit(ResetPasswordState.error(error));
        },
      );
    } catch (e) {
      emit(ResetPasswordState.error(ApiErrorModel(
        error: 'Error occurred while resending code: $e',
        meta: Meta(message: 'Error occurred while resending code: $e'),
      )));
    }
  }

  void startCooldown() {
    _cooldownSeconds = cooldownDuration;
    _cooldownTimer?.cancel();
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_cooldownSeconds > 0) {
        _cooldownSeconds--;
      } else {
        timer.cancel();
        _resendCount = 0;
      }
    });
  }

  @override
  Future<void> close() {
    _cooldownTimer?.cancel();
    return super.close();
  }
}

