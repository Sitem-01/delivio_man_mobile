
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:flutter/material.dart';

class AppProduct extends StatelessWidget {
  final String imagePath;
  final double width;
  final double height;
  final BoxFit fit;
  final Color backgroundColor;
 AppProduct({ Key? key,
    required this.imagePath,
    this.width = 80,
    this.height = 80,
    this.fit = BoxFit.cover,
    this.backgroundColor = ColorsManager.primaryColor, // Fond par défaut amber
  }) : super(key: key);

  @override
  Widget build(BuildContext context){
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10), // Coins arrondis
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ClipRRect(
          
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            imagePath,
            width: width,
            height: height,
            fit: fit,
            errorBuilder: (context, error, stackTrace) => Image.asset(
              imagePath, // Image par défaut
              width: width,
              height: height,
              fit: fit,
            ),
          ),
        ),
      ),
    );
  }
}