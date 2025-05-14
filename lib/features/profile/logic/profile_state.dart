import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_state.freezed.dart';

@freezed
class ProfileState<T> with _$ProfileState<T> {
  const factory ProfileState.initial() = _Initial;
  const factory ProfileState.loading() = Loading;
  const factory ProfileState.success(T data) = Success<T>;
  const factory ProfileState.error({required String error}) = Error;

  const factory ProfileState.passwordUpdateLoading() = PasswordUpdateLoading;
  const factory ProfileState.passwordUpdateSuccess() = PasswordUpdateSuccess;
  const factory ProfileState.passwordUpdateError({required String error}) = PasswordUpdateError<T>;

  const factory ProfileState.imageUpdateLoading() = ImageUpdateLoading;
  const factory ProfileState.imageUpdateSuccess(T data) = ImageUpdateSuccess<T>;
  const factory ProfileState.imageUpdateError({required String error}) = ImageUpdateError<T>;
}
