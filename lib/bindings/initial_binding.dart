import 'package:get/get.dart';

import '../controller/bluetooth_controller.dart';
import '../controller/device_controller.dart';
import '../controller/video_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(BluetoothController());
    Get.put(DeviceController());
    Get.put(VideoStreamController());
  }
}