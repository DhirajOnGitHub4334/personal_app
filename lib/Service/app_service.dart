import 'dart:convert';
import 'dart:developer';

import 'package:flutter/services.dart';

import '../Constant/assets_img_const.dart';

class AppServices {
  Future<Map<String, dynamic>> fetchProjectData() async {
    try {
      final String response =
          await rootBundle.loadString(AssetsImageConstant.projectData);

      return json.decode(response);
    } catch (e) {
      log("Error in fetchProjectData :$e");
      throw "Something went wrong in fetchProjectData :$e";
    }
  }

  Future<Map<String, dynamic>> fetchPersionalData() async {
    try {
      final String response =
          await rootBundle.loadString(AssetsImageConstant.personalData);

      return json.decode(response);
    } catch (e) {
      log("Error in fetchPersionalData :$e");
      throw "Something went wrong in fetchPersionalData :$e";
    }
  }
}

AppServices appServices = AppServices();
