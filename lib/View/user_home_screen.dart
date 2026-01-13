import 'package:dw/Widget/bottom_bar_widget.dart';
import 'package:dw/Widget/progress_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Controller/home_controller.dart';
import '../Widget/personal_data_widget.dart';
import '../Widget/safe_area_widget.dart';
import '../Widget/user_image_widget.dart';

class UserHomeScreen extends StatefulWidget {
  const UserHomeScreen({super.key});

  @override
  State<UserHomeScreen> createState() => _UserHomeScreenState();
}

class _UserHomeScreenState extends State<UserHomeScreen> {
  final homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SafeAreaWidget(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Obx(() {
              if (homeController.isLoading.value) {
                return const ProgressIndicatorWidget();
              }

              final item = homeController.personalModel.value;

              return SingleChildScrollView(
                child: Column(
                  children: [
                    //Image Stack
                    UserImageWidget(
                      technology: item?.technology ?? '',
                      userName: item?.name ?? '',
                    ),

                    //Personal Data
                    PersonalDatWidget(
                      description: item?.description ?? '',
                      emailId: item?.mediaChannel?.email ?? '',
                      linkedInId: item?.mediaChannel?.linkedin ?? '',
                      mobileNu: item?.mediaChannel?.mobileNo ?? '',
                      personalQuote: item?.personalQuote ?? '',
                      skills: item?.skills ?? [],
                      experience: item?.experience ?? [],
                    ),

                    SizedBox(height: 20.h),

                    // Divider(),
                    BottomBarWidget(
                      description: item?.description ?? '',
                      designation: item?.designation ?? '',
                      emailId: item?.mediaChannel?.email ?? '',
                      mobileNu: item?.mediaChannel?.mobileNo ?? '',
                      name: item?.name ?? '',
                      personalQuote: item?.personalQuote ?? '',
                    ),
                  ],
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
