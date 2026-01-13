import 'package:dw/ResponsiveUI/responsive.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modal_side_sheet/modal_side_sheet.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Constant/assets_img_const.dart';
import '../Constant/string_const.dart';

TextStyle textStyle(BuildContext context, {FontWeight? fontWeight}) {
  return GoogleFonts.aclonica(
    textStyle: Theme.of(context)
        .textTheme
        .bodySmall!
        .copyWith(fontWeight: fontWeight ?? FontWeight.normal),
  );
}

//Common Text
Widget buildCommonStyleText({
  required String text,
  double? fontSize,
  FontWeight? fontWeight,
  Color? color,
}) {
  return Text(
    text,
    style: GoogleFonts.aclonica(
        fontSize: fontSize ?? 14.sp,
        color: color ?? Colors.purple[900],
        fontWeight: fontWeight ?? FontWeight.normal),
  );
}

Gradient commonLinearGrad() {
  return const LinearGradient(
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
    colors: [
      Color(0xFFEFB1FA),
      Color(0xFFE977FD),
      Color(0xFFB54BC8),
      Color(0xFFC35CD5),
      Color(0xFF9720B8),
      Color(0xFF851F97),
      Color(0xFF691C99),
    ],
  );
}

//Common Text
Widget buildCommonText({
  required String text,
  double? fontSize,
  FontWeight? fontWeight,
  Color? color,
}) {
  return Text(
    text,
    style: TextStyle(
        fontSize: fontSize ?? 14.sp,
        color: color ?? Colors.black,
        fontWeight: fontWeight ?? FontWeight.normal),
  );
}

void commonSheet(
  BuildContext context, {
  required String name,
  required String designation,
  required String mobileNu,
  required String emailId,
  required String description,
  required String personalQuote,
}) {
  showModalSideSheet(
    context: context,
    width: Responsive.isMobile() ? Get.width : (Get.width) / 2,
    ignoreAppBar: false,
    body: Container(
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(AssetsImageConstant.splashBackgroundImg),
            fit: BoxFit.cover,
            opacity: 0.4),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 80.h, 20.w, 10.h),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            height: Get.height,
            decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFC1117E), width: 4),
                borderRadius: BorderRadius.circular(20.r)),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 200,
                      width: 200,
                      child: Image.asset(AssetsImageConstant.personalImg),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildCommonStyleText(
                            text: name, color: Colors.pink[500]),
                        SizedBox(height: 8.h),
                        buildCommonStyleText(
                            text: designation,
                            fontSize: 12.sp,
                            color: Colors.pink[500]),
                        SizedBox(height: 8.h),
                        buildCommonStyleText(
                            text: emailId,
                            fontSize: 12.sp,
                            color: Colors.pink[500]),
                        SizedBox(height: 8.h),
                        buildCommonStyleText(
                            text: mobileNu,
                            fontSize: 12.sp,
                            color: Colors.pink[500]),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                Text(
                  description,
                  maxLines: 20,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge!
                      .copyWith(color: Colors.pink[500]),
                ),
                SizedBox(height: 6.h),
                Text(
                  personalQuote,
                  maxLines: 20,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge!
                      .copyWith(color: Colors.pink[500]),
                )
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

Future<void> clickOnLinkedUrl(String uri) async {
  final url = Uri.parse(uri);

  if (await canLaunchUrl(url)) {
    await launchUrl(url);
  } else {
    throw 'Could not launch call to: $url';
  }
}

Future<void> launchEmail(String email) async {
  final Uri emailLaunchUri = Uri(
    scheme: 'mailto',
    path: email,
    query: Uri.encodeFull(
      'subject=Subject of the email&body=Body of the email',
    ),
  );

  if (await canLaunchUrl(emailLaunchUri)) {
    await launchUrl(emailLaunchUri, mode: LaunchMode.externalApplication);
  } else {
    debugPrint('Could not launch email client.');
  }
}

void commonImgDialog(String imgName) {
  Get.dialog(
    Dialog(
      child: Container(
        height: 510.h,
        width: 400.w,
        margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
        child: Column(
          children: [
            SizedBox(
              height: 460.h,
              width: 400.w,
              child: Image.asset(imgName),
            ),
            SizedBox(height: 14.h),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Padding(
                  padding: EdgeInsets.only(right: 20.w),
                  child: buildCommonText(
                      text: AppStringConstant.ok.toUpperCase(),
                      fontSize: 20.sp,
                      color: Colors.red),
                ),
              ),
            ),
            SizedBox(height: 10.h),
          ],
        ),
      ),
    ),
  );
}
