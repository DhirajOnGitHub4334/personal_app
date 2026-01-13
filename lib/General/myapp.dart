import 'package:dw/Routes/route_name.dart';
import 'package:dw/Routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/route_manager.dart';

import '../AppTheme/app_theme.dart';
import '../Constant/string_const.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(
        MediaQuery.of(context).size.width,
        MediaQuery.of(context).size.height,
      ),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: AppStringConstant.appTitle,
        theme: appThemeData(),
        getPages: RouteGenerator.getRoute(),
        initialRoute: RouteName.splashScreen,
      ),
    );
  }
}
