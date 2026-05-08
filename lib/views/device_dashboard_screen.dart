import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/device_controller.dart';
import 'video_screen.dart';

class DeviceDashboardScreen extends StatelessWidget {

  DeviceDashboardScreen({super.key});

  final DeviceController controller =
  Get.find<DeviceController>();

  @override
  Widget build(BuildContext context) {

    controller.fetchStatus();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Device Dashboard"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Obx(() {

          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Card(
                child: ListTile(
                  title: const Text("Device Status"),
                  subtitle: Text(controller.status.value),
                ),
              ),

              const SizedBox(height: 20),

              Card(
                child: ListTile(
                  title: const Text("Battery"),
                  subtitle:
                  Text("${controller.battery.value}%"),
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  Get.to(() => VideoScreen());
                },
                child: const Text("Open Live Stream"),
              ),
            ],
          );
        }),
      ),
    );
  }
}