import 'package:delivio_delivery_man/core/helpers/spacing.dart';
import 'package:flutter/material.dart';

import '../../../../core/theming/styles.dart';

class ProfitsCard extends StatelessWidget {
  final String? commandId;
  final String? date;
  final String? profitAmount;
  const ProfitsCard({super.key, this.commandId, this.date, this.profitAmount});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
        //padding: const EdgeInsets.symmetric(horizontal: 20),
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        height: MediaQuery.sizeOf(context).height * 0.16,
        width: MediaQuery.sizeOf(context).width * 0.8,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black12,
                  blurRadius: 5.0,
                  offset: Offset(0.0, 0.75))
            ]),
        child: Column(
            children:  [
              // first row of the date that profit enterd the account
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(Icons.calendar_month_sharp, size: 10, color: Colors.grey[500],),
                    horizontalSpace(5),
                    Text(date!, style: TextStyles.commandeDate.copyWith(color: Colors.grey[500]),),

                  ],
                ),
              ),
              // second row of the command id and hold command data
              Padding(padding: EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image.asset('assets/images/png/filledlogo.png', width: 20, height: 20,),
                    horizontalSpace(5),
                    Text('Commande', style: TextStyles.titleButton.copyWith(color: Colors.black),),
                    horizontalSpace(5),
                    Text('#${commandId}', style: TextStyles.commandeDate.copyWith(color: Colors.black, fontSize: 14),),

                  ],
                ),
              ),
              // third row of the profit amount and logo
             Padding(padding: EdgeInsets.symmetric( vertical: 15, horizontal: 25),
             child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
               crossAxisAlignment: CrossAxisAlignment.end,
               children: [
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.black,
                    ),
                    child: Icon(Icons.euro, color: Colors.white, size: 12,),
                  ),
                  horizontalSpace(5),
                  Text(profitAmount!, style: TextStyles.titleButton.copyWith(color: Colors.black),),
                  horizontalSpace(5),
                 Text('€', style: TextStyles.titleButton.copyWith(color: Colors.black),),


               ],
             ),
             )


            ]));
  }
}
