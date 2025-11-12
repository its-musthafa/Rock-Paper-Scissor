import 'package:flutter/material.dart';
import 'package:rock_paper_scissor/app_router.dart';

class RockPaperScissorApp extends StatelessWidget {
  const RockPaperScissorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rock Paper Scissor',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blueAccent),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
