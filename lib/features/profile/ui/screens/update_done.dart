import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/path_images.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theming/colors.dart';
import '../../../../core/theming/styles.dart';

class UpdateDone extends StatefulWidget {
  const UpdateDone({Key? key}) : super(key: key);

  @override
  State<UpdateDone> createState() => _UpdateDoneState();
}

class _UpdateDoneState extends State<UpdateDone> {
  late ConfettiController _confettiController;

  @override void initState() {
super.initState();
_confettiController = ConfettiController(duration: const Duration(seconds: 4));
_confettiController.play();

Future.delayed(const Duration(seconds: 4), () {
context.pushNamed(Routes.profileScreen) ;
});
}

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  
  @override
Widget build(BuildContext context) {
  return Scaffold(
    body: Stack(
      alignment: Alignment.center,
      children: [
        SizedBox.expand(
          child: Container(color: Colors.transparent),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(PathImages.pathcheckOrange),
            verticalSpace(20),
            Text(
              "Modification effectuée avec succès.",
              style: TextStyles.titleDescription.copyWith(
                color: ColorsManager.primaryColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        Positioned.fill(
          child: ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            colors:  [
              ColorsManager.primaryColor,
              ColorsManager.primaryColor.withOpacity(0.8),
              ColorsManager.primaryColor.withOpacity(0.6),
              ColorsManager.primaryColor.withOpacity(0.4),
              ColorsManager.primaryColor.withOpacity(0.2),
            ],
            emissionFrequency: 0.05,   // Plus de confettis par seconde
            numberOfParticles: 50,     // Nombre total de confettis à lancer
            maxBlastForce: 40,         // Force max du jet des confettis
            minBlastForce: 20,         // Force min
            gravity: 0.2,              // Gravité pour retomber plus doucement
          ),
        ),
      ],
    ),
  );
}

}
