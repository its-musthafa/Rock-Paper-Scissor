import 'dart:developer';

import 'package:rock_paper_scissor/services/vision_service.dart';

class AppInitializer {
  static Future<void> initialize() async {
    log('AppInitializer: Initializing repos, services, everything in here!');
    await VisionService.instance.initialize();
  }
}
