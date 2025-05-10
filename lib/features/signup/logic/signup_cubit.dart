import 'dart:io';

import 'package:delivio_delivery_man/features/signup/data/models/signup_request.dart';
import 'package:delivio_delivery_man/features/signup/data/repo/signup_repo.dart';
import 'package:delivio_delivery_man/features/signup/logic/signup_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class SignupCubit extends Cubit<SignupState> {
  final SignupRepo _signupRepo;
  final ImagePicker _picker = ImagePicker();

  SignupCubit(this._signupRepo) : super(const SignupState.initial());

  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController languageCodeController = TextEditingController();
  TextEditingController countryCodeController = TextEditingController();

  File? _selectedImage;
  File? get selectedImage => _selectedImage;

  final formKey = GlobalKey<FormState>();

  Future<void> pickImage() async {
    try {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        _selectedImage = File(pickedFile.path);
        emit(SignupState.imageUpdated(_selectedImage));
      }
    } catch (e) {
      emit(SignupState.error(error: "Erreur lors de la sélection de l'image"));
    }
  }

  void emitSignupStates() async {
    if (!formKey.currentState!.validate()) return;

    emit(const SignupState.loading());

    try {
      final nameParts = fullNameController.text.trim().split(' ');
      final firstName = nameParts.first;
      final lastName = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

      final response = await _signupRepo.signup(
        SignupRequest(
          firstName: firstName,
          lastName: lastName,
          email: emailController.text,
          password: passwordController.text,
          phone: phoneController.text,
          languageCode: languageCodeController.text,
          countryCode: countryCodeController.text,
          profile: _selectedImage,
          role: 'DELIVERY',
        ),
      );

      response.when(
        success: (signupResponse) {
          emit(SignupState.success(signupResponse));
        },
        failure: (error) {
          emit(SignupState.error(error: error.toString()));
        },
      );
    } catch (e) {
      emit(SignupState.error(error: e.toString()));
    }
  }
}
