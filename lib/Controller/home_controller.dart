import 'dart:developer';

import 'package:dw/Service/app_service.dart';
import 'package:get/get.dart';

import '../Model/personal_info_model.dart';

class HomeController extends GetxController {
  final personalModel = Rx<PersonalInfoModel?>(null);

  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPersonalData();
  }

  Future<void> fetchPersonalData() async {
    try {
      isLoading.value = true;

      final res = await appServices.fetchPersionalData();

      print("👉 Response For fetchPersonalData : $res");

      personalModel.value = PersonalInfoModel.fromJson(res);
    } catch (e) {
      log("Error in fetchPersonalData :$e");
    } finally {
      isLoading.value = false;
    }
  }
}
