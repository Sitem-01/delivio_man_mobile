import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/networking/api_error_model.dart';

part 'reset_password_state.freezed.dart';

@freezed
class ResetPasswordState<T> with _$ResetPasswordState<T> {
  const factory ResetPasswordState.initial() = _Initial<T>;
  const factory ResetPasswordState.loading() = Loading<T>;
  const factory ResetPasswordState.success(T data) = Success<T>;
  const factory ResetPasswordState.resendSuccess(T data) = ResendSuccess<T>;
  const factory ResetPasswordState.error(ApiErrorModel apiErrorModel) = Error<T>;
}
