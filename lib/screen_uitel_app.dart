import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:groceries_app/core/routing/app_router.dart';
import 'package:groceries_app/core/routing/routes.dart';
import 'package:groceries_app/core/theming/colors_app.dart';

class GroceriesApp extends StatelessWidget {
  final AppRouter? appRouter;

  const GroceriesApp({super.key, this.appRouter});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Groceries App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            scaffoldBackgroundColor: ColorsApp.backGroundWhite,
            fontFamily: 'Cairo',
          ),
          onGenerateRoute: appRouter?.generateRoute,
          initialRoute: Routes.splashScreen,
        );
      },
    );
  }
}
