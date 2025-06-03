import 'package:delivio_delivery_man/core/helpers/path_images.dart';
import 'package:delivio_delivery_man/core/networking/api_error_model.dart';
import 'package:delivio_delivery_man/core/widgets/app_main_button.dart';
import 'package:flutter/material.dart';

import 'app_dialog.dart';

void setupError(BuildContext context, ApiErrorModel apiErrorModel, String content, {VoidCallback? onPressed ,  } ) {
  showDialog(
    context: context,
    builder: (context) => AppDialog(
      title: Image.asset(PathImages.pathImageWarning, height: 70, width: 70),
      content: content,
      button: AppMainButton(
        buttonText: "Fermer",
        onPressed: () {
          if (onPressed != null) {
            onPressed();
          } else {
            Navigator.of(context).pop(); // ou context.pop() si tu utilises GoRouter
          }
        },
      ),
    ),
  );
}

void setupSucess(BuildContext context,  { ApiErrorModel? apiErrorModel ,VoidCallback? onPressed}) {
  showDialog(
    context: context,
    builder: (context) => AppDialog(
      title: Image.asset(PathImages.pathImageWarning, height: 70, width: 70),
      content: apiErrorModel!.getAllErrorMessages().toString(),
      button: AppMainButton(
        buttonText: "Fermer",
        onPressed: () {
          if (onPressed != null) {
            onPressed();
          } else {
            Navigator.of(context).pop(); // ou context.pop() si tu utilises GoRouter
          }
        },
      ),
    ),
  );
}
