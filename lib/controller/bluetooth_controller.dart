import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class BluetoothController extends GetxController {

  RxList<ScanResult> devices = <ScanResult>[].obs;

  RxBool isScanning = false.obs;

  BluetoothDevice? connectedDevice;

  @override
  void onInit() {
    super.onInit();
    requestPermissions();
  }

  Future<void> requestPermissions() async {
    await [
      Permission.bluetooth,
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.location,
    ].request();
  }

  Future<void> startScan() async {

    devices.clear();

    isScanning.value = true;

    FlutterBluePlus.startScan(timeout: const Duration(seconds: 5));

    FlutterBluePlus.scanResults.listen((results) {
      devices.value = results;
    });

    await Future.delayed(const Duration(seconds: 5));

    isScanning.value = false;
  }

  Future<void> connectDevice(BluetoothDevice device) async {

    await device.connect(
      license: License.free,
    );

    connectedDevice = device;
  }

  Future<void> disconnectDevice() async {
    await connectedDevice?.disconnect();
    connectedDevice = null;
  }
}