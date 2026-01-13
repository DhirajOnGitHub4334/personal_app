import 'package:dw/Utils/common_utils.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Constant/string_const.dart';
import '../Routes/route_name.dart';

class BottomBarWidget extends StatelessWidget {
  const BottomBarWidget({
    super.key,
    required this.name,
    required this.designation,
    required this.mobileNu,
    required this.emailId,
    required this.description,
    required this.personalQuote,
  });

  final String name;
  final String designation;
  final String mobileNu;
  final String emailId;
  final String description;
  final String personalQuote;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
            color: Colors.black54, borderRadius: BorderRadius.circular(10.r)),
        child: IntrinsicWidth(
          stepWidth: MediaQuery.of(context).size.width,
          child: IntrinsicHeight(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () => Get.toNamed(RouteName.termCondition),
                            child: buildCommonText(
                                text: AppStringConstant.termCond,
                                fontSize: 12.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10.h),
                          GestureDetector(
                            onTap: () => commonSheet(
                              context,
                              description: description,
                              designation: designation,
                              emailId: emailId,
                              mobileNu: mobileNu,
                              name: name,
                              personalQuote: personalQuote,
                            ),
                            child: buildCommonText(
                                text: AppStringConstant.aboutUs,
                                fontSize: 12.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
                const Divider(),
                buildCommonText(
                    text: AppStringConstant.priceRule,
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                    fontSize: 11.sp),
                buildCommonText(
                    text: AppStringConstant.tradeMark,
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                    fontSize: 11.sp),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
