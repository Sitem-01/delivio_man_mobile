import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:delivio_delivery_man/core/widgets/app_main_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/helpers/spacing.dart';
import '../widgets/profits_card.dart';

class ProfitsScreen extends StatelessWidget {
  const ProfitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// todo: this one is for replacement with the right widget of appbar
          Container(
            height: 150,
            color: ColorsManager.primaryColor,
            child: const Center(
              child: Text(
                'custom appbar holder',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "Mes gains de livraisons :",
              style: TextStyles.titleLogin,
            ),
          ),
          verticalSpace(10),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverAnimatedList(
                  initialItemCount: 3,
                  itemBuilder: (context, index, animation) {
                    return ProfitsCard();
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical:4, horizontal: 12),
            child: WithdrawButton(iconAsset: "assets/images/png/moneybag.png",buttonText: "235€", onPressed: (){}),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: AppMainButton(buttonText: "Retirer Maintenant", onPressed: (){}),
          ),
          verticalSpace(10)
        ],
      ),
    );
  }
}