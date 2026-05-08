import 'package:get/get.dart';

import '../services/api_services.dart';
class DeviceController extends GetxController {

  final ApiService apiService = ApiService();

  RxBool isLoading = false.obs;

  RxString status = "Offline".obs;

  RxInt battery = 0.obs;

  Future<void> fetchStatus() async {

    isLoading.value = true;

    final response = await apiService.getDeviceStatus();

    status.value = response["completed"] ? "Online" : "Offline";

    battery.value = 78;

    isLoading.value = false;
  }
}