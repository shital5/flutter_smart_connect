import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/video_controller.dart';

class VideoScreen extends StatelessWidget {

  VideoScreen({super.key});

  final VideoStreamController controller =
  Get.find<VideoStreamController>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Stream"),
      ),

      body: GetBuilder<VideoStreamController>(
        builder: (_) {

          if (controller.chewieController == null) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(16),

            child: Chewie(
              controller:
              controller.chewieController!,
            ),
          );
        },
      ),
    );
  }
}