import 'package:chewie/chewie.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class VideoStreamController extends GetxController {

  late VideoPlayerController videoPlayerController;

  ChewieController? chewieController;

  @override
  void onInit() {
    super.onInit();

    initializeVideo();
  }

  Future<void> initializeVideo() async {

    videoPlayerController = VideoPlayerController.networkUrl(
      Uri.parse(
        "https://samplelib.com/lib/preview/mp4/sample-5s.mp4",
      ),
    );

    await videoPlayerController.initialize();

    chewieController = ChewieController(
      videoPlayerController: videoPlayerController,
      autoPlay: false,
      looping: true,
    );

    update();
  }

  @override
  void onClose() {
    videoPlayerController.dispose();
    chewieController?.dispose();
    super.onClose();
  }
}