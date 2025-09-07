import 'package:get/get.dart';
import 'package:vision_iq/model/gemini_model.dart';

class VideoProvider extends GetxController {
  GeminiModel? model;

  void updateGeminiModel({required GeminiModel newModel}) {
    model = newModel;
    update();
  }
}
