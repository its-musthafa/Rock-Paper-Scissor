import 'package:flutter/material.dart';
import 'package:rock_paper_scissor/app.dart';
import 'package:rock_paper_scissor/app_initiazlizer.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  AppInitializer.initialize();
  runApp(const RockPaperScissorApp());
}
