import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:flutter/material.dart';

class AppDialog extends StatelessWidget {
  Widget title;
  String content;
  Widget? button;
  AppDialog(
      {super.key, required this.title, required this.content, this.button});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      title: title,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(content,
              style: TextStyles.contentDialog, textAlign: TextAlign.center),
          verticalSpace(20),
          button ?? const SizedBox.shrink(),
        ],
      ),
    );
  }
}
