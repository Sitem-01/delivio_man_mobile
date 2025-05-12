
import 'package:flutter/material.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/theming/styles.dart';
import '../../../../generated/l10n.dart';


class LogoTitleSubtitle extends StatelessWidget {
  const LogoTitleSubtitle({ Key? key }) : super(key: key);

  @override
  Widget build(BuildContext context){
    return Column(

      children: [
        verticalSpace(100),
        Padding(
          padding: const EdgeInsets.only(right: 30),
          child: Image.asset('assets/images/png/logo.png', height: 100, width: 100),
        ),
        Text(S.of(context).welcome, style: TextStyles.titleLogin),
        Text(S.of(context).merci_login, style: TextStyles.subTitleLogin),
      ],
    );
  }
}