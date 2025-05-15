import 'package:delivio_delivery_man/core/theming/styles.dart';
import 'package:flutter/material.dart';

class InfoRow extends StatelessWidget {
 final String label ;
 final  String value ;
const InfoRow({ Key? key  , required this.label , required this.value}) : super(key: key);

  @override
  Widget build(BuildContext context){
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RichText(
        text: TextSpan(
          text: label + ' ',
          style: TextStyles.orderDetailsLabel,
          children: [
            TextSpan(
              text: value,
              style: TextStyles.orderDetailsValue
            )
          ],
        ),
      ),
    );
  }
}