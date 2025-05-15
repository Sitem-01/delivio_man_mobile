import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/widgets/app_confirmation.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';
import '../../../../core/widgets/app_main_button.dart';
import '../widgets/info_row.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

class OrderDetailsScreen extends StatelessWidget {

   OrderDetailsScreen({super.key , });
   Future<void> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await url_launcher.launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor, // orange en haut
      body: Column(
        children: [
          verticalSpace(50),
          const Expanded(
            child: Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: Colors.black,
                child: Text(
                  "LE\nQG",
                  textAlign: TextAlign.center,
                  style:
                      TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                verticalSpace(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Commande de le QG',
                        style: TextStyles.titleOrderDetails),
                    InkWell(
                      onTap: () {
                        makePhoneCall("0123456789");
                      },
                      child: CircleAvatar(
                        backgroundColor: ColorsManager.primaryColor,
                        child: Icon(Icons.phone, color: ColorsManager.white),
                      ),
                    )
                  ],
                ),
                verticalSpace(40),
                const InfoRow(
                    label: "Adresse du restaurant :",
                    value: "123 Rue Lafayette, Clichy"),
                const InfoRow(
                    label: "Adresse de livraison :",
                    value: "1 Rue de la Dhuys, 93470 Coubron"),
                const InfoRow(label: "Temps estimé :", value: "30 min"),
                const InfoRow(label: "Montant :", value: "15€"),
                const InfoRow(label: "Distance :", value: "1.2 km"),
                const InfoRow(label: "Contenu :", value: "2 Burgers, 1 Pizza"),
                const InfoRow(
                    label: "Heure estimée de livraison :", value: "11:45min"),
                const SizedBox(height: 30),
                AppMainButton(
                    buttonText: "M'attendre",
                    onPressed: () {
                      showDialog(context: context, builder: (_) {
                        return AppConfirmation(
                          onPressedOne: () {
                            context.pushNamed(
                              Routes.attributeToMe,
                            );
                            // Add your logic for "M'attendre" button here
                          },
                          onPressedTwo: () {
                            context.pop();
                          },
                        content:
                            'Souhaitez vous vraiment attribuer la commande de ‘leQG’ ?',
                        buttonTextOne: 'Attribuer',
                        buttonTextTwo: 'Annuler',
                        fontStyleButton: TextStyles.titleButton.copyWith(
                          color: ColorsManager.white,
                        ),
                      
                        fontStyleButtonTwo: TextStyles.titleButton.copyWith(
                          color: ColorsManager.primaryColor,
                        ),
                      );
                      });
                    }),
                const SizedBox(height: 10),
                AppMainButton(
                  textStyle: TextStyles.titleButton.copyWith(
                    color: ColorsManager.primaryColor,
                  ),
                  backgroundColor: ColorsManager.white,
                  buttonText: "Ignorer",
                  colorBorder: ColorsManager.primaryColor,
                  buttonHeight: 55.h,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
