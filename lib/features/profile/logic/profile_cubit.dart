import 'package:bloc/bloc.dart';
import 'package:delivio_delivery_man/features/profile/data/models/user_data.dart';
import 'package:delivio_delivery_man/features/profile/data/repo/profile_repo.dart';
import 'package:delivio_delivery_man/features/profile/logic/profile_state.dart';

import 'package:flutter/material.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository _profileRepository;
  final formKey = GlobalKey<FormState>();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final languageCodeController = TextEditingController();
  final passwordController = TextEditingController();

  String countryCode = 'TN';
  UserData? currentUser;
  String? profileImagePath;

  ProfileCubit(this._profileRepository) : super(const ProfileState.initial());

  @override
  Future<void> close() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    languageCodeController.dispose();
    passwordController.dispose();
    return super.close();
  }

  void updateCountryCode(String code) {
    countryCode = code;
  }

  Future<void> loadUserProfile() async {
    try {
      emit(ProfileState.loading());
      final user = await _profileRepository.getUserProfile();

      user.when(success: (data) {
        currentUser = data; // Assigner les données de l'utilisateur
        // Assurer que les contrôleurs sont bien remplis
        firstNameController.text = currentUser?.firstName ?? '';
        lastNameController.text = currentUser?.lastName ?? '';
        emailController.text = currentUser?.email ?? '';
        phoneController.text = currentUser?.phone ?? '';
        languageCodeController.text = 'fr';
        // Ajout de logs pour vérifier les valeurs des contrôleurs
        print("firstNameController.text: ${currentUser?.firstName}");
        print("lastNameController.text: ${lastNameController.text}");
        print("emailController.text: ${emailController.text}");
        print("phoneController.text: ${phoneController.text}");

        emit(ProfileState.success(data));
            }, failure: (error) {
        emit(ProfileState.error(error: error));
      });
    } catch (e) {
      emit(ProfileState.error(error: e.toString()));
    }
  }
}