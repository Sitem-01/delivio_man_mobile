import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppCircleButton extends StatelessWidget {
  Color buttonColor;
  Color iconColor;
  IconData icon;
  int? iconSize;
  final VoidCallback onPressed;
  AppCircleButton(
      {super.key,
      required this.icon,
      required this.buttonColor,
      required this.iconColor,
      required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: CircleAvatar(
          backgroundColor: buttonColor,
          child: Icon(icon, color: iconColor, size: 25, grade: 20)),
    );
  }
}
