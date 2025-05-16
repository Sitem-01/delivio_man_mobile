import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/routing/routes.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:delivio_delivery_man/core/widgets/app_confirmation.dart';
import 'package:delivio_delivery_man/core/widgets/app_main_button.dart';
import 'package:delivio_delivery_man/features/orders_available/data/model/orders_response.dart';
import 'package:delivio_delivery_man/features/orders_available/ui/widgets/info_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

class OrderDetailsScreen extends StatelessWidget {
  final Order order;

  const OrderDetailsScreen({super.key, required this.order});

  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    await url_launcher.launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
    final restaurant = order.restaurant;

    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      body: Column(
        children: [
          verticalSpace(50),
          Expanded(
            child: CircleAvatar(
              radius: 40.r, // Rayon circulaire
              backgroundColor: Colors.grey.shade200, // Optionnel : fond si image vide
              backgroundImage: NetworkImage(
                restaurant.restaurantLogo ?? '',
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
                    Text(
                      'Commande de ${restaurant.restaurantName ?? "le restaurant"}',
                      style: TextStyles.titleOrderDetails,
                    ),
                    InkWell(
                      onTap: () {
                        if (restaurant.restaurantPhone != null) {
                          makePhoneCall(restaurant.restaurantPhone!);
                        }
                      },
                      child: CircleAvatar(
                        backgroundColor: ColorsManager.primaryColor,
                        child: const Icon(Icons.phone, color: Colors.white),
                      ),
                    )
                  ],
                ),
                verticalSpace(40),
                InfoRow(
                  label: "Adresse du restaurant :",
                  value: restaurant.restaurantAddress ?? "Non disponible",
                ),
                InfoRow(
                  label: "Adresse de livraison :",
                  value: order.address,
                ),
                InfoRow(
                  label: "Temps estimé :",
                  value: "${restaurant.approximateDeliveryTime ?? 0} min",
                ),
                InfoRow(
                  label: "Montant :",
                  value: "${order.totalAmount.toStringAsFixed(2)} €",
                ),
                InfoRow(
                  label: "Distance :",
                  value: "1.2 km", // Tu peux la calculer plus tard si besoin
                ),
                InfoRow(
                  label: "Contenu :",
                  value: "${order.quantity} article(s)",
                ),
                InfoRow(
                  label: "Heure estimée de livraison :",
                  value: order.createdAt.substring(11, 16), // Extrait HH:mm
                ),
                const SizedBox(height: 30),
                AppMainButton(
                  buttonText: "M’attribuer",
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) {
                        return AppConfirmation(
                          content:
                          "Souhaitez-vous vraiment attribuer la commande de '${restaurant.restaurantName ?? "le restaurant"} ?",
                          buttonTextOne: "Attribuer",
                          buttonTextTwo: "Annuler",
                          fontStyleButton: TextStyles.titleButton.copyWith(
                            color: ColorsManager.white,
                          ),
                          fontStyleButtonTwo:
                          TextStyles.titleButton.copyWith(
                            color: ColorsManager.primaryColor,
                          ),
                          onPressedOne: () {
                            context.pushNamed(Routes.attributeToMe);
                          },
                          onPressedTwo: () {
                            context.pop();
                          },
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 10),
                AppMainButton(
                  textStyle: TextStyles.titleButton.copyWith(
                    color: ColorsManager.primaryColor,
                  ),
                  backgroundColor: ColorsManager.white,
                  buttonText: "Ignorer",
                  colorBorder: ColorsManager.primaryColor,
                  buttonHeight: 55.h,
                  onPressed: () {
                    context.pop();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
