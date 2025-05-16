import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:flutter/material.dart';


import '../../../../core/helpers/path_images.dart';
import '../../../../core/helpers/shared_preference_helper.dart';
import '../../../../core/theming/styles.dart';


class UserChoiceScreen extends StatelessWidget {
  const UserChoiceScreen({super.key});

  void _saveUserRole(BuildContext context, int role) async {
    final prefs = SharedPreferencesHelper();
    await prefs.setInt('user_role', role);

    // Debug facultatif :
     print("Rôle enregistré : $role");

    // Ici, tu peux naviguer vers l'écran suivant si tu veux
     Navigator.pushNamed(context, '/loginScreen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 37),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo + Titre
                Column(
                  children: [
                    Image.asset(
                      PathImages.pathlogochoice,
                      height: 60,
                    ),



                  ],
                ),

                const SizedBox(height: 48),

                 Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Bienvenue',
                      style: TextStyles.titleLogin),
                ),

                const SizedBox(height: 10),

                 Text(
                  'Sélectionnez votre rôle pour accéder à l’expérience qui vous correspond :',
                  textAlign: TextAlign.left,
                     style: TextStyles.radioTitle.copyWith(
                       fontSize: 16,

                     )
                ),

                const SizedBox(height: 20),

                // Bouton Livreur Interne
                GestureDetector(
                  onTap: () => _saveUserRole(context, 1),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                    decoration: BoxDecoration(
                      color:  ColorsManager.backgroundColorSignupScreen,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child:  Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Image.asset(
                          PathImages.pathchoicetwo,
                          height: 20,
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Livreur interne',

                          style: TextStyle(
                            fontSize: 16,

                            color: ColorsManager.primaryColorDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // Bouton Livreur Indépendant
                GestureDetector(
                  onTap: () => _saveUserRole(context, 2),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                    decoration: BoxDecoration(
                      color:  ColorsManager.backgroundColorSignupScreen,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child:  Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          PathImages.pathchoiceone,
                          height: 20,
                        ),
                        SizedBox(width: 12),
                        Text(
                          'Livreur indépendant',
                          style: TextStyle(
                            fontSize: 16,
                            color: ColorsManager.primaryColorDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
