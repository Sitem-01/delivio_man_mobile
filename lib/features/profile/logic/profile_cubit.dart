import 'package:bloc/bloc.dart';
import 'package:delivio_delivery_man/features/profile/data/models/user_data.dart';
import 'package:delivio_delivery_man/features/profile/data/repo/profile_repo.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_state.dart';
import 'package:flutter/material.dart';

class ProfileCubit extends Cubit<ProfileState> {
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

  Future<void> loadUserProfile() async {
    // Prevent multiple simultaneous loading requests
    if (_isLoading || state is Loading) return;

    try {
      _isLoading = true;
      emit(const ProfileState.loading());
      final result = await _profileRepository.getUserData();

      result.when(
        success: (userData) {
          currentUser = userData;
          fullNameController.text = userData.username ?? '';
          emailController.text = userData.email ?? '';
          phoneController.text = userData.phone ?? '';
          emit(ProfileState.success(userData));
        },
        failure: (error) {
          emit(ProfileState.error(error: error));
        },
      );
    } catch (e) {
      emit(ProfileState.error(error: e.toString()));
    } finally {
      _isLoading = false;
    }
  }

  Future<void> updateUsername(String newUsername) async {
    try {
      emit(const ProfileState.loading());
      final updatedUser = await _profileRepository.updateUsername(newUsername);
      currentUser = updatedUser;
      fullNameController.text = updatedUser.username ?? '';
      emit(ProfileState.success(updatedUser));
    } catch (e) {
      emit(ProfileState.error(error: e.toString()));
    }
  }

  Future<void> updateEmail(String newEmail) async {
    try {
      emit(const ProfileState.loading());
      final updatedUser = await _profileRepository.updateEmail(newEmail);
      currentUser = updatedUser;
      emailController.text = newEmail;
      emit(ProfileState.success(updatedUser));
    } catch (e) {
      emit(ProfileState.error(error: e.toString()));
    }
  }

  Future<void> updatePhoneNumber(String phoneNumber, String countryCode) async {
    try {
      emit(const ProfileState.loading());
      final updatedUser =
          await _profileRepository.updatePhoneNumber(phoneNumber, countryCode);
      currentUser = updatedUser;
      phoneController.text = phoneNumber;
      emit(ProfileState.success(updatedUser));
    } catch (e) {
      emit(ProfileState.error(error: e.toString()));
    }
  }

  Future<void> updatePassword({
  required String oldPassword,
  required String newPassword,
}) async {
  try {
    emit(const ProfileState.passwordUpdateLoading());
    final updatedUser = await _profileRepository.updatePassword(
      oldPassword: oldPassword,
      newPassword: newPassword,
    );
    emit(const ProfileState.passwordUpdateSuccess());
  } catch (e) {
    emit(ProfileState.passwordUpdateError(error: e.toString()));
  }
}

  void updateCountryCode(String code) {
    countryCode = code;
  }

  @override
  Future<void> close() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
