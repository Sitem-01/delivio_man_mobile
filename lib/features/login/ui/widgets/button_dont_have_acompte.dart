
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/networking/api_constants.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/font_weight_helper.dart';
import '../../../../core/theming/styles.dart';
import '../../../../core/widgets/app_main_button.dart';
import '../../../../generated/l10n.dart';
import '../../../signup/data/repo/signup_repo.dart';
import '../../../signup/logic/signup_cubit.dart';
import '../../../signup/ui/screens/signup_screen.dart';

class ButtonDontHaveAcompte extends StatelessWidget {
  final VoidCallback onPressed;
  final int role;
  const ButtonDontHaveAcompte({super.key, required this.onPressed,required this.role,});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppMainButton(
          buttonText: S.of(context).connexion,
          onPressed: onPressed,
        ),
        verticalSpace(20),
        if (role != 1) // 👈 Seulement si le rôle n'est pas 1
          Text.rich(
            TextSpan(
              text: S.of(context).pas_de_compte,
              style: TextStyles.emailPassword.copyWith(
                fontSize: 9,
                fontWeight: FontWeightHelper.regular,
              ),
              children: [
                WidgetSpan(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => BlocProvider(
                          create: (_) => SignupCubit(
                            SignupRepo(
                              ApiService(
                                Dio()..options.baseUrl = ApiConstants.apiBaseUrl,
                              ) as Dio,
                            ),
                          ),
                          child: const SignupScreen(),
                        ),
                      ));
                    },
                    child: Text(
                      S.of(context).creer_compte,
                      style: TextStyles.emailPassword.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeightHelper.medium,
                        color: ColorsManager.primaryColorDark,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          const SizedBox(), // 👈 ou tu peux afficher un autre message ici
      ],
    );
  }

}
