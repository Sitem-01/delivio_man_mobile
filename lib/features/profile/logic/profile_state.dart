import 'dart:io';

import 'package:delivio_delivery_man/features/profile/data/models/profile_update_response.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/networking/api_error_model.dart';

part 'profile_state.freezed.dart';

@freezed
class ProfileState<T> with _$ProfileState<T> {
  const factory ProfileState.initial() = _Initial;
  const factory ProfileState.loading() = Loading;
  const factory ProfileState.success(ProfileResponse data) = Success;
  const factory ProfileState.error(ApiErrorModel apiErrorModel) = Error;
 // update password
  const factory ProfileState.passwordUpdateLoading() = PasswordUpdateLoading;
  const factory ProfileState.passwordUpdateSuccess(ProfileResponse data ) = PasswordUpdateSuccess;
  const factory ProfileState.passwordUpdateError(ApiErrorModel apiErrorModel) = PasswordUpdateError<T>;
 // update image
  const factory ProfileState.imageUpdateLoading() = ImageUpdateLoading;
  const factory ProfileState.imageUpdateSuccess(T data) = ImageUpdateSuccess<T>;
  const factory ProfileState.imageUpdateError(ApiErrorModel apiErrorModel) = ImageUpdateError;
  // update user name
  const factory ProfileState.userNameUpdateLoading() = UserNameUpdateLoading;
  const factory ProfileState.userNameUpdateSuccess(ProfileResponse data) = UserNameUpdateSuccess;
  const factory ProfileState.userNameUpdateError(ApiErrorModel apiErrorModel) = UserNameUpdateError<T>;

  // update phone number
  const factory ProfileState.phoneNumberUpdateLoading() = PhoneNumberUpdateLoading;
  
  const factory ProfileState.phoneNumberUpdateSuccess(T data) = PhoneNumberUpdateSuccess<T>;
  const factory ProfileState.phoneNumberUpdateError(ApiErrorModel apiErrorModel) = PhoneNumberUpdateError<T>;

  // update photo profile   
  const factory ProfileState.photoPicked(File file) = PhotoPicked;
  const factory ProfileState.photoUpdateLoading() = PhotoUpdateLoading;
  const factory ProfileState.photoUpdateSuccess(T data) = PhotoUpdateSuccess<T>;  
  const factory ProfileState.photoUpdateError(ApiErrorModel apiErrorModel) = PhotoUpdateError<T>;

}