// providers/video_provider.dart
import 'dart:developer';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:vision_iq/model/gemini_model.dart';
import 'package:vision_iq/service/gemini_service.dart';
import 'package:vision_iq/provider/video_provider.dart';

import '../component/kcustom_loading.dart';

class VideoAnalyzer {
  static Future<void> pickVideo({
    required VideoProvider videoProvider,
    required BuildContext context,
  }) async {
    var status = await Permission.videos.request();
    if (status.isGranted) {
      // safe to proceed
      final picker = ImagePicker();
      final video = await picker.pickVideo(source: ImageSource.gallery);
      log("Video path: ${video?.path}");

      if (video != null) {
        final frame = await VideoThumbnail.thumbnailFile(
          video: video.path,
          imageFormat: ImageFormat.JPEG,
          timeMs: 2000,
          quality: 80,
        );
        log('Extracted frame path: $frame');
        log('Extracted frame path: ${frame}');
        final file = File(frame!);
        CustomPopups.showCustomLoading(context);
        GeminiModel? model = await GeminiService.extractDataFromImage(file);
        Navigator.pop(context);
        if (model == null) return;
        videoProvider.updateGeminiModel(newModel: model);
      }
    }
  }
}
