import 'package:get/get.dart';
import 'package:vision_iq/provider/video_provider.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VideoProvider(), fenix: true);
  }
}
