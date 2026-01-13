import 'package:dw/Utils/common_utils.dart';
import 'package:dw/Widget/bottom_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../Constant/string_const.dart';
import '../Controller/project_data_controller.dart';
import '../Model/project_data_model.dart';
import '../Widget/progress_indicator_widget.dart';
import '../Widget/safe_area_widget.dart';

class ProjectScreen extends StatefulWidget {
  const ProjectScreen({super.key});

  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends State<ProjectScreen> {
  final projectController = Get.put(ProjectDataController());

  @override
  Widget build(BuildContext context) {
    return SafeAreaWidget(
      child: Scaffold(
        body: Obx(
          () {
            //Loading Bar
            if (projectController.isLoading.value) {
              return const ProgressIndicatorWidget();
            }

            final projectData =
                projectController.projectDataModel.value?.projectData;

            final personalData = projectController.personalModel.value;

            return Padding(
              padding: EdgeInsets.all(8.r),
              child: Column(
                children: [
                  //build Init Title
                  _buildInitialTitle(),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(height: 20.h),

                          //build List Data
                          _buildListData(projectData),

                          SizedBox(height: 50.h),
                          BottomBarWidget(
                            description: personalData?.description ?? '',
                            designation: personalData?.designation ?? '',
                            emailId: personalData?.mediaChannel?.email ?? '',
                            mobileNu:
                                personalData?.mediaChannel?.mobileNo ?? '',
                            name: personalData?.name ?? '',
                            personalQuote: personalData?.personalQuote ?? '',
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  //Initial Name Widget
  Widget _buildInitialTitle() {
    return Padding(
      padding: EdgeInsets.all(8.r),
      child: Center(
        child: buildCommonStyleText(
            text: AppStringConstant.project,
            color: Colors.purple[900],
            fontSize: 30.sp),
      ),
    );
  }

  //List Of Project
  Widget _buildListData(List<ProjectDatum>? projectData) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: projectData?.length ?? 0,
      itemBuilder: (context, index) {
        final item = projectData;

        if (item == null || item.isEmpty) {
          return Container();
        }

        return Container(
          margin: EdgeInsets.only(bottom: 10.h),
          decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF4A148C)),
              borderRadius: BorderRadius.circular(12.r)),
          child: IntrinsicHeight(
            child: IntrinsicWidth(
              stepWidth:Get.width,
              child: Padding(
                padding: EdgeInsets.all(8.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildCommonStyleText(
                        text: item[index].projectName ?? '',
                        fontSize: 16.sp,
                        color: Colors.purple[900]),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: List.generate(
                        item[index].description?.length ?? 0,
                        (subIndex) {
                          final subItem = item[index].description;
                          if (subItem == null) {
                            return Container();
                          }
                          return buildTextWidget(subItem[subIndex]);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildTextWidget(String msg) {
    return Padding(
      padding: EdgeInsets.only(left: 120.w),
      child: buildCommonText(text: msg, color: Colors.purple[900]),
    );
  }
}
