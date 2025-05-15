
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/shared_preference_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/helpers/shared_preference_helper.dart';

import '../../../core/helpers/spacing.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/colors.dart';
import '../../../core/theming/styles.dart';
import '../../../core/widgets/app_dialog.dart';
import '../../../core/widgets/app_main_button.dart';
import '../../../core/widgets/app_text_field.dart';

import '../../../generated/l10n.dart';
import '../logic/localisation_cubit.dart';
import '../logic/localisation_state.dart';

class LocalisationScreen extends StatefulWidget {
  const LocalisationScreen({super.key});

  @override
  State<LocalisationScreen> createState() => _LocalisationScreenState();
}

class _LocalisationScreenState extends State<LocalisationScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LocalisationCubit>().loadSavedAddress();
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LocalisationCubit>();

    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BlocBuilder<LocalisationCubit, LocalisationState>(
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(S.of(context).salut,
                    style: TextStyles.titleLocalisationscreen),
                verticalSpace(20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    S.of(context).saisir_adresse,
                    textAlign: TextAlign.center,
                    style: TextStyles.subTitleLocalisationscreen,
                  ),
                ),
                verticalSpace(20),
                BlocListener<LocalisationCubit, LocalisationState>(
                  listener: (context, state) {
                    state.whenOrNull(
                      loaded: (adresse, _) {
                        _controller.text = adresse;
                        SharedPreferencesHelper().setString('address', adresse);
                        SharedPreferencesHelper().setDouble('latitude',
                            context.read<LocalisationCubit>().latitude!);
                        SharedPreferencesHelper().setDouble('longitude',
                            context.read<LocalisationCubit>().longitude!);
                      },
                      error: (message) {
                        print('Erreur : $message');
                        showDialog(
                            context: context,
                            builder: (context) {
                              return AppDialog(
                                title: Text(
                                  "Activer la localisation",
                                  style: TextStyles.titleDescription,
                                  textAlign: TextAlign.center,
                                ),
                                content: "Pour utiliser cette fonctionnalité, vous devez activer la localisation dans les paramètres de votre appareil.",
                                button: AppMainButton(
                                  buttonText: "Fermer",
                      colorBorder: ColorsManager.white,
                      buttonHeight: 55.h,
                      onPressed: () {
                        context.pop();
                      
                      },
                    ),
                  );
                        });

                                content:
                                    "Pour utiliser cette fonctionnalité, vous devez activer la localisation dans les paramètres de votre appareil.",
                                button: AppMainButton(
                                  buttonText: "Fermer",
                                  colorBorder: ColorsManager.white,
                                  buttonHeight: 55.h,
                                  onPressed: () {
                                    context.pop();
                                  },
                                ),
                              );
                            });
                      },
                    );
                  },
                  child: AppTextFormField(
                    controller: _controller,
                    validator: (d) => null,
                    enabledBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(6)),
                      borderSide:
                          BorderSide(color: ColorsManager.white, width: 1),
                    ),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.location_on,
                          color: ColorsManager.gray),
                      onPressed: () {
                        context.read<LocalisationCubit>().getCurrentLocation();
                      },
                    ),
                  ),
                ),

                verticalSpace(30),
                AppMainButton(
                  buttonText: S.of(context).chercher,
                  colorBorder: ColorsManager.white,
                  buttonHeight: 55.h,
                  onPressed: () {
                    if (_controller.text.isNotEmpty) {
                      context.pushNamed(Routes.restaurantScreen,
                          arguments: _controller.text);
                    } else {
                   /*    AppDialog(
                    title: Text("Activer la localisation"),
                    content:
                        'Cette fonctionnalité nécessite l\'accès à votre position. Veuillez activer la localisation pour continuer.',
                  ); */
                      context.pushNamed(Routes.ordersAvailableScreen,
                          arguments: _controller.text);
                    } else {
                      
                    }
                  },
                ),
                verticalSpace(20),

                // ✅ Bloc State avec Freezed
                state.when(
                  initial: () => const SizedBox(),
                  loading: () => const CircularProgressIndicator(),
                  error: (message) => const SizedBox(),/* AppDialog(
                    title: Text("Activer la localisation"),
                    content:
                        'Cette fonctionnalité nécessite l\'accès à votre position. Veuillez activer la localisation pour continuer.',
                  ), */

                  error: (message) => const SizedBox(),
                  
                  loaded: (address, suggestions) {
                    if (_controller.text.isEmpty) {
                      // Ne pas surcharger le champ si l'utilisateur a déjà tapé quelque chose
                      _controller.text = address;
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (suggestions.isNotEmpty) ...[
                          Text(S.of(context).suggestions,
                              style: const TextStyle(color: Colors.white)),
                          verticalSpace(10),
                          ...suggestions.map((s) => ListTile(
                                title: Text(s,
                                    style:
                                        const TextStyle(color: Colors.white)),
                                onTap: () {
                                  _controller.text = s;
                                  cubit.selectSuggestion(s);
                                },
                              )),
                        ],
                      ],
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
