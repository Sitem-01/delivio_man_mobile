
import 'package:flutter/material.dart';

import '../../../../generated/l10n.dart';

class NoNofications extends StatelessWidget {
const NoNofications({ Key? key }) : super(key: key);

  @override
  Widget build(BuildContext context){
    return Scaffold(
      
         body: Center(
          child: Text(
            "aucune_notification",
            style: TextStyle(fontSize: 20),),
        ),


    ) ;
  }
}