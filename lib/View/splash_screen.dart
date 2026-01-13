import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Constant/assets_img_const.dart';
import '../Routes/route_name.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    navigatFunc();
  }

  void navigatFunc() {
    Future.delayed(const Duration(seconds: 2), () {
      Get.toNamed(RouteName.homeScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AssetsImageConstant.splashBackgroundImg),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        body: Center(
          child: SizedBox(
            height: Get.height * 0.4,
            width: Get.width * 1,
            child: Image.asset(AssetsImageConstant.splashIconImg),
          ),
        ),
      ),
    );
  }
}
