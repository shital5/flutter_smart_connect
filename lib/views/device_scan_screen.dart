import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:get/get.dart';
import '../controller/bluetooth_controller.dart';
import 'device_dashboard_screen.dart';

class DeviceScanScreen extends StatelessWidget {

  DeviceScanScreen({super.key});

  final BluetoothController controller =
  Get.find<BluetoothController>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("SmartConnect"),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: controller.startScan,
        child: const Icon(Icons.search),
      ),

      body: Obx(() {

        return ListView.builder(
          itemCount: controller.devices.length,
          itemBuilder: (context, index) {

            ScanResult result = controller.devices[index];

            return ListTile(
              title: Text(
                result.device.platformName.isEmpty
                    ? "Unknown Device"
                    : result.device.platformName,
              ),

              subtitle: Text(result.device.remoteId.str),

              trailing: ElevatedButton(
                onPressed: () async {

                  await controller.connectDevice(result.device);

                  Get.to(() => DeviceDashboardScreen());
                },
                child: const Text("Connect"),
              ),
            );
          },
        );
      }),
    );
  }
}