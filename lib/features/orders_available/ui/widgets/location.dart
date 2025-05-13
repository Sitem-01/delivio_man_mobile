
import 'package:delivio_delivery_man/core/helpers/extensions.dart';
import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Location extends StatelessWidget {
   final String adresse ;
  const Location({Key? key , required this.adresse}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(

          color: ColorsManager.primaryColor,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(35),
            bottomRight: Radius.circular(35),
          )),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: IconButton(
                onPressed: () {
                  context.pop() ;
                },
                icon:  const Icon(
                  Icons.arrow_back_ios,
                  color: ColorsManager.primaryColorDark,
                )),
          ),
          Column(
            children: [
              const Icon(
                Icons.location_on,
                color: ColorsManager.white,
              ),
              verticalSpace(5),
               Text(
                adresse,
                style: TextStyles.adressRestaurantscreen,
                textAlign: TextAlign.center,
              ),
              verticalSpace(20)
            ],
          ),
        ],
      ),
    );
  }
}
