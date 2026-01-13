import 'dart:developer';

import 'package:dw/Service/app_service.dart';
import 'package:get/get.dart';

import '../Model/personal_info_model.dart';
import '../Model/project_data_model.dart';

class ProjectDataController extends GetxController {
  final projectDataModel = Rx<ProjectDataModel?>(null);
  final personalModel = Rx<PersonalInfoModel?>(null);

  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProjectData();
    fetchPersonalData();
  }

  Future<void> fetchProjectData() async {
    try {
      isLoading.value = true;

      final res = await appServices.fetchProjectData();

      print("👉 Getting Data Of Project :$res");

      projectDataModel.value = ProjectDataModel.fromJson(res);
    } catch (e) {
      log("Getting Error in FetchProjectData : $e");
    } finally {
      isLoading.value = false;
    }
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
