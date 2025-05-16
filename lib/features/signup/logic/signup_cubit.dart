import 'dart:io';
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
          emit(const SignupState.error(error: "Image trop volumineuse (max 6 Mo)."));
          return;
        }

        _selectedImage = image;
        emit(SignupState.imageUpdated(_selectedImage));
      } else {
        print('Aucune image sélectionnée') ;
        emit(const SignupState.error(error: "Aucune image sélectionnée."));
      }
    } catch (e) {
       print('Erreur lors de la sélection de limage ') ;
      emit(SignupState.error(error: "Erreur lors de la sélection de l'image : $e"));
    }
  }

  Future<void> emitSignupStates() async {
    print("start cubit") ; 
    if (!formKey.currentState!.validate()) {
      print('Veuillez remplir tous les champs correctement ') ;
      emit(const SignupState.error(error: "Veuillez remplir tous les champs correctement."));
      return;
    }

    if (_selectedImage == null) {
      print('Veuillez sélectionner une image de profil') ;
      emit(const SignupState.error(error: "Veuillez sélectionner une image de profil."));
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
      
        emit(SignupState.error(error: error.toString()));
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
