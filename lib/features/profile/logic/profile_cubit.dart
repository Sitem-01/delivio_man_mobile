import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:delivio_delivery_man/core/networking/api_error_model.dart';
import 'package:delivio_delivery_man/features/profile/data/models/profile_update_response.dart';
import 'package:flutter/material.dart';
import 'package:delivio_delivery_man/core/networking/api_result.dart';
import 'package:delivio_delivery_man/features/profile/data/models/user_data.dart';
import 'package:delivio_delivery_man/features/profile/data/repo/profile_repo.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_state.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/helpers/app_string.dart';
import '../../../core/routing/routes.dart';
import '../data/models/phone_update_request.dart';
import '../data/models/photo_update_request.dart';
import '../data/models/username_update_request.dart';
import 'package:delivio_delivery_man/core/networking/api_error_model.dart'
    as api_error;

class ProfileCubit extends Cubit<ProfileState> {
  final ImagePicker _picker = ImagePicker();
  final ProfileRepository _profileRepository;
  final formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  String countryCode = 'TN';
  UserData? currentUser;
  String? profileImagePath;
  bool _isLoading = false;

  ProfileCubit(this._profileRepository) : super(const ProfileState.initial());
  File? _selectedImage;
  File? get selectedImage => _selectedImage;

  Future<void> pickImage() async {
    try {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        final image = File(pickedFile.path);
        final int maxSizeInMB = 1;
        final int fileSize = await image.length();

        if (fileSize > maxSizeInMB * 1024 * 1024) {
          print("size");
          emit(ProfileState.photoUpdateError(ApiErrorModel(
            error: AppString.signupErrorImageSize,
            meta: api_error.Meta(message: AppString.signupErrorImageSize),
          )));
          return;
        }

        if (image.path.isEmpty) {
          emit(ProfileState.photoUpdateError(ApiErrorModel(
            error: AppString.signupErrorImageNotSelected, 
            meta: api_error.Meta(
            message: AppString.signupErrorImageNotSelected),
          )));
          return;
        }

        _selectedImage = image;
        emit(ProfileState.photoPicked(image));
        /* emit(ProfileState.Success) */
      } else {
        print('Aucune image sélectionnée');
        emit(ProfileState.photoUpdateError(ApiErrorModel(
          error: AppString.signupErrorImageNotSelected,
          meta: api_error.Meta(message: AppString.signupErrorImageNotSelected),
        )));
      }
    } catch (e) {
      print('Erreur lors de la sélection de limage ');
      emit(ProfileState.photoUpdateError(
        ApiErrorModel(
          meta: api_error.Meta(message: e.toString()),
        ),
      ));
    }
  }

  Future<void> emitPhotoStates() async {
    print("start cubit photo");

    if (_selectedImage == null) {
      print('Veuillez sélectionner une image de profil');
      emit(ProfileState.photoUpdateError(ApiErrorModel(
          error: AppString.signupErrorImageNotSelected,
          meta:
              api_error.Meta(message: AppString.signupErrorImageNotSelected))));
      return;
    }
    print('loading photo');
    emit(const ProfileState.photoUpdateLoading());

    final request = PhotoUpdateRequest(profile: _selectedImage);

    final result = await _profileRepository.updateImage(request);

    result.when(
      success: (profileResponse) {
        print("success photo");
        emit(ProfileState.photoUpdateSuccess(profileResponse));
      },
      failure: (error) {
        print('Erreur lors de changer image cubit : $error');

        print(_selectedImage);

        emit(ProfileState.photoUpdateError(error));
      },
    );
  }

  Future<void> loadUserProfile() async {
    if (_isLoading || state is Loading) return;
    _isLoading = true;
    emit(const ProfileState.loading());
    final result = await _profileRepository.getUserData();
    result.when(
      success: (userData) {
        currentUser = userData.data;
        fullNameController.text = userData.data.username ?? '';
        emailController.text = userData.data.email ?? '';
        phoneController.text = userData.data.phone ?? '';
        emit(ProfileState.success(userData));
      },
      failure: (error) => emit(ProfileState.error(error)),
    );
    _isLoading = false;
  }

  Future<void> _performUpdate({
    required Future<ApiResult<ProfileResponse>> Function() updateFn,
    required void Function(UserData) onSuccess,
  }) async {
    emit(const ProfileState.loading());
    final result = await updateFn();
    result.when(
      success: (data) {
        currentUser = data.data;
        onSuccess(data.data);
        print("username updated 400");
        emit(ProfileState.success(data));
      },
      failure: (error) {
        print(error);
        print("username updated 400 failre");
        emit(ProfileState.error(error));
      },
    );
  }

  Future<void> updateUsername(String newUsername) async {
    emit(const ProfileState.loading());
    final result = await _profileRepository.updateUsername(
      UsernameUpdateRequest(userName: newUsername),
    );
    result.when(
      success: (user) {
        currentUser = user.data;
        fullNameController.text = user.data.username ?? '';
        print("username updated 400");
        emit(ProfileState.userNameUpdateSuccess(user));
      },
      failure: (error) {
        print("username updated 400 failre");
        print(error);
        print("username updated 400 failre");
        emit(ProfileState.userNameUpdateError(error));
      },
    );
  }

  Future<void> updateEmail(String newEmail) async {
    await _performUpdate(
      updateFn: () => _profileRepository.updateEmail(newEmail),
      onSuccess: (user) => emailController.text = user.email ?? '',
    );
  }

  Future<void> updatePhoneNumber(
    String phoneNumber,
  ) async {
    await _performUpdate(
      updateFn: () => _profileRepository
          .updatePhoneNumber(PhoneUpdateRequest(phone: phoneNumber)),
      onSuccess: (user) => phoneController.text = user.phone ?? '',
    );
  }

  Future<void> updatePassword(
      {required String oldPassword, required String newPassword}) async {
    emit(const ProfileState.passwordUpdateLoading());
    final result = await _profileRepository.updatePassword(
      oldPassword: oldPassword,
      newPassword: newPassword,
    );
    result.when(
      success: (response) => emit(ProfileState.passwordUpdateSuccess(response)),
      failure: (eroor) => emit(ProfileState.passwordUpdateError(eroor)),
    );
  }

  void updateCountryCode(String code) => countryCode = code;

  @override
  Future<void> close() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
