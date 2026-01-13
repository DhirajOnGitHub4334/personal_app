import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Constant/assets_img_const.dart';
import '../Utils/common_utils.dart';

class UserImageWidget extends StatelessWidget {
  const UserImageWidget(
      {super.key, required this.technology, required this.userName});

  final String userName;
  final String technology;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(60.w, 30.h, 60.w, 0),
              child: Container(
                width: double.infinity,
                height: 140.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.r),
                      topRight: Radius.circular(20.r)),
                  gradient: commonLinearGrad(),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 20.w, right: 20.w),
              child: Container(
                width: double.infinity,
                height: 140.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: commonLinearGrad()),
              ),
            ),
            SizedBox(height: 20.h),
          ],
        ),
        Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: EdgeInsets.only(top: (140 - 30).h),
            child: Column(
              children: [
                InkWell(
                  onTap: () => commonImgDialog(AssetsImageConstant.personalImg),
                  child: CircleAvatar(
                    maxRadius: 60.r,
                    backgroundImage:
                        AssetImage(AssetsImageConstant.personalImg),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  userName,
                  style: GoogleFonts.aclonica(
                      textStyle: Theme.of(context)
                          .textTheme
                          .bodySmall!
                          .copyWith(color: Colors.white, fontSize: 16.sp)),
                ),
                Text(
                  technology,
                  style: GoogleFonts.aclonica(
                      textStyle: Theme.of(context)
                          .textTheme
                          .bodySmall!
                          .copyWith(color: Colors.white, fontSize: 12.sp)),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
