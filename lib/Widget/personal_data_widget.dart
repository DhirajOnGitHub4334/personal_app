import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../Constant/string_const.dart';
import '../Model/personal_info_model.dart';
import '../Utils/common_utils.dart';

class PersonalDatWidget extends StatelessWidget {
  const PersonalDatWidget({
    super.key,
    required this.mobileNu,
    required this.description,
    required this.emailId,
    required this.linkedInId,
    required this.personalQuote,
    required this.skills,
    required this.experience,
  });

  final String linkedInId;
  final String mobileNu;
  final String emailId;
  final String description;
  final String personalQuote;
  final List<String> skills;
  final List<Experience> experience;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          //Contact Info Data
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: IntrinsicWidth(
              stepWidth: MediaQuery.of(context).size.width,
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //Media Channel
                      Center(
                        child: buildCommonStyleText(
                            text: AppStringConstant.personalInfoData),
                      ),
                      SizedBox(height: 10.h),

                      //Media Channel Container
                      _buildRowData(
                          name: AppStringConstant.mobileNo,
                          data: mobileNu,
                          flag: 1),
                      _buildRowData(
                          name: AppStringConstant.emailId,
                          data: emailId,
                          flag: 1),
                      _buildRowData(
                          name: AppStringConstant.linkedIN,
                          data: linkedInId,
                          flag: 2)
                    ],
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 10.h),

          //Description Container
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: IntrinsicWidth(
              stepWidth: Get.width,
              child: IntrinsicHeight(
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                  child: Column(
                    children: [
                      Center(
                        child: buildCommonStyleText(
                            text: AppStringConstant.description),
                      ),
                      SizedBox(height: 14.h),
                      buildCommonStyleText(text: description, fontSize: 12.sp),
                      SizedBox(height: 10.h),
                      buildCommonStyleText(text: personalQuote, fontSize: 12.sp)
                    ],
                  ),
                ),
              ),
            ),
          ),

          //Skills
          Container(
            margin: EdgeInsets.symmetric(vertical: 10.h),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: IntrinsicWidth(
              stepWidth: Get.width,
              child: IntrinsicHeight(
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                  child: Column(
                    children: [
                      Center(
                        child: buildCommonStyleText(
                            text: AppStringConstant.skills),
                      ),
                      SizedBox(height: 10.h),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(
                          skills.length,
                          (index) {
                            if (skills.isEmpty) {
                              return Container();
                            }

                            return Padding(
                              padding: EdgeInsets.only(right: 10.w),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  buildCommonStyleText(
                                      text: "${(index + 1).toString()}. "),
                                  Expanded(
                                      child: buildCommonStyleText(
                                          text: skills[index])),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          //Experience
          Container(
            margin: EdgeInsets.symmetric(vertical: 10.h),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: IntrinsicWidth(
              stepWidth: Get.width,
              child: IntrinsicHeight(
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                  child: Column(
                    children: [
                      Center(
                        child: buildCommonStyleText(
                            text: AppStringConstant.experience),
                      ),
                      SizedBox(height: 10.h),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(
                          experience.length,
                          (index) {
                            if (experience.isEmpty) {
                              return Container();
                            }

                            return _buildExperienceContainer(experience[index]);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRowData(
      {required String name, required String data, required int flag}) {
    //flag ==0 then Not clickable
    //flag ==1 for Email
    //Flag ==2 for Linked in
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Row(
        children: [
          buildCommonStyleText(
              text: name, fontSize: 12.sp, fontWeight: FontWeight.bold),
          SizedBox(width: 12.h),
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                onTap: (flag == 0)
                    ? null
                    : (flag == 1)
                        ? () => launchEmail(data)
                        : () => clickOnLinkedUrl(data),
                child: buildCommonStyleText(text: data, fontSize: 12.sp),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildExperienceContainer(Experience experience) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 10.h),
          _buildRowData(
              name: AppStringConstant.company,
              data: experience.company ?? '',
              flag: 0),
          _buildRowData(
              name: AppStringConstant.role,
              data: experience.role ?? '',
              flag: 0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(experience.responsibilities?.length ?? 0,
                (index) {
              final item = experience.responsibilities;

              if (item == null || item.isEmpty) {
                return Container();
              }
              return Padding(
                padding: EdgeInsets.only(left: 120.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildCommonStyleText(
                        text: "${(index + 1).toString()}.", fontSize: 12.sp),
                    Expanded(
                      child: buildCommonStyleText(
                          text: item[index],
                          color: Colors.purple[900],
                          fontSize: 12.sp),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
