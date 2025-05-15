
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helpers/path_images.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/theming/styles.dart';
import '../../../../core/widgets/app_back_button.dart';

class AttributeToMeDone   extends StatelessWidget {
  const AttributeToMeDone({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      
      body: SafeArea(
        child: Stack(
          children: [
            const CustomBackButton(
              
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(PathImages.pathCheckCircle),
                    verticalSpace(10),
                    Text(
                      "Commande prise avec succès",
                      style: TextStyles.contentTitle,
                      textAlign: TextAlign.center,
                    ),
                    verticalSpace(10),
                    SizedBox(
                      width: 250.w,
                      child: Text(
                        "Votre réclamation a bien été envoyée !\nNous l’examinerons et vous contacterons dans les plus brefs délais.",
                        style: TextStyles.timeEstimation
                            .copyWith(color: ColorsManager.white),
                        textAlign: TextAlign.center,
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
