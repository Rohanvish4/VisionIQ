import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:vision_iq/provider/video_provider.dart';
import 'package:vision_iq/ui/analysis_results_view.dart';

import '../service/video_analyzer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final videoProvider = Get.find<VideoProvider>();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text("VisionIQ"),
        backgroundColor: const Color.fromARGB(0, 87, 10, 10),
        elevation: 5,
      ),
      body: GetBuilder<VideoProvider>(
        builder: (controller) {
          if (controller.model != null) {
            return AnalysisResultsView(model: controller.model!);
          } else {
            return const InitialView();
          }
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await VideoAnalyzer.pickVideo(
            videoProvider: videoProvider,
            context: context,
          );
        },
        backgroundColor: const Color(0xFF6366F1),
        foregroundColor: Colors.white,
        elevation: 2,
        icon: const Icon(Icons.video_library_outlined),
        label: Text(
          videoProvider.model != null ? "Analyze New Video" : "Select Video",
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}

class InitialView extends StatelessWidget {
  const InitialView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: const Color(0xFF6366F1).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.play_circle_outline,
                size: 64,
                color: Color(0xFF6366F1),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              "Tap to analyze a video",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F2937),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              "Get instant insights about environments,\nobjects, and inventory in your videos",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
