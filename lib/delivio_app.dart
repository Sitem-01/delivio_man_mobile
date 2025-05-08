
import 'package:delivio_delivery_man/core/routing/router.dart';
import 'package:delivio_delivery_man/core/routing/routes.dart';
import 'package:delivio_delivery_man/core/theming/colors.dart';
import 'package:delivio_delivery_man/features/language/logic/language_cubit.dart';
import 'package:delivio_delivery_man/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'generated/l10n.dart';

class DelivioApp extends StatelessWidget {


  AppRouter appRouter;
  DelivioApp({super.key, required this.appRouter});

  



  @override
  Widget build(BuildContext context) {
    
    return BlocProvider(
      create: (_) => LanguageCubit(),
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        child: BlocBuilder<LanguageCubit, Locale>(
          builder: (context, locale) {
            return MaterialApp(
              navigatorKey: navigatorKey,
              locale: locale,
              localizationsDelegates: const [
                S.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: S.delegate.supportedLocales,
              theme: ThemeData(
                primaryColor: ColorsManager.primaryColor,
                scaffoldBackgroundColor: ColorsManager.white,
              ),
              onGenerateRoute: appRouter.generateRoute ,
              debugShowCheckedModeBanner: false,

             

              initialRoute: Routes.signupScreen,

            );
          },
        ),
      ),
    );
  }
}