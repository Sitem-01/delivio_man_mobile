import 'dart:io';
import 'package:delivio_delivery_man/core/helpers/app_string.dart';
import 'package:delivio_delivery_man/core/networking/api_error_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../data/models/signup_request.dart';
import '../data/repo/signup_repo.dart';
import 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  final SignupRepo _signupRepo;
  final ImagePicker _picker = ImagePicker();

  SignupCubit(this._signupRepo) : super(const SignupState.initial());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController languageCodeController = TextEditingController();
  final TextEditingController countryCodeController = TextEditingController();

  File? _selectedImage;
  File? get selectedImage => _selectedImage;

  Future<void> pickImage() async {
    try {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        final image = File(pickedFile.path);
        final int maxSizeInMB = 6;
        final int fileSize = await image.length();

        if (fileSize > maxSizeInMB * 1024 * 1024) {
          emit( SignupState.error(error: ApiErrorModel(
            error: "La taille de l'image doit être inférieure à 6 Mo.",
            meta: Meta(message: "La taille de l'image doit être inférieure à 6 Mo."),
          )));
          return;
        }

        _selectedImage = image;
        emit(SignupState.imageUpdated(_selectedImage));
      } else {
        print('Aucune image sélectionnée') ;
        emit( SignupState.error(error: ApiErrorModel(
          error: "Aucune image sélectionnée.",
          meta: Meta(message: "Aucune image sélectionnée."),
        )));
      }
    } catch (e) {
       print('Erreur lors de la sélection de limage ') ;
      emit(SignupState.error(error: ApiErrorModel(
        error: "Erreur lors de la sélection de l'image : ${e.toString()}",
        meta: Meta(message: "Erreur lors de la sélection de l'image : ${e.toString()}"),
      )));
    }
  }

  Future<void> emitSignupStates() async {
    print("start cubit") ; 
    if (!formKey.currentState!.validate()) {
      print('Veuillez remplir tous les champs correctement ') ;
      emit( SignupState.error(error: ApiErrorModel(
        error: AppString.signupErrorChamps,
        meta: Meta(message: AppString.signupErrorChamps),
      )));
      return;
    }

    if (_selectedImage == null) {
      print('Veuillez sélectionner une image de profil') ;
      emit( SignupState.error(error: ApiErrorModel(
        error: AppString.signupErrorImageNotSelected,
        meta: Meta(message: AppString.signupErrorImageNotSelected),
      )));
      return;
    }
     print('loading') ;
    emit(const SignupState.loading());

    final request = SignupRequest(
  userName: firstNameController.text,
  email: emailController.text,
  password: passwordController.text,
  role: 'CLIENT',
  fcmToken: 'fGfDCx9mToiSPIK0c9gebC:APA91bGwULVKqlGafFcb612ujkz0JPaqWqG9_PNHlOGnIpaAzkStxy39QiJnxeKBEZF3eqFrlanbTZdxoc7lZHXEo8ehOZKfiuzoldqJqRzsySUa53QpVLg',
  phoneNumber: phoneController.text,

  languageKey: languageCodeController.text,
  firstName: 'Slim', // ✅ important
  lastName: 'Ben Salah', // ✅ obligatoire
  adresse: 'Tunis',
  profile: _selectedImage, // si tu as une image
);

    final result = await _signupRepo.signup(request);

    result.when(
      success: (signupResponse) {
        emit(SignupState.success(signupResponse));
      },
      failure: (error) {
        print('Erreur lors de l\'inscription cubit : $error') ;
        print(firstNameController.text);
        print(passwordController.text);
        print(emailController.text);
        print(phoneController.text);
        print(languageCodeController.text); 
        print(_selectedImage);
      
        emit(SignupState.error(error: ApiErrorModel(
          error:  error.getAllErrorMessages(),
          meta: Meta(message: error.getAllErrorMessages()),
        )));
      },
    );
  }

  @override
  Future<void> close() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    languageCodeController.dispose();
    countryCodeController.dispose();
    return super.close();
  }
}
