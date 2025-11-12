import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  Future<void> _launchEmail() async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'its.musthafa.s@gmail.com',
      query: 'subject=Rock Paper Scissors AI App Feedback',
    );

    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    } else {
      debugPrint('Could not launch email client');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'How to Play',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 32),

              _buildInstructionStep(
                icon: Icons.timer_3,
                title: 'Wait for the Countdown',
                description:
                    "When you start a game, a countdown from 3 will appear. Get your hand ready!",
              ),
              _buildInstructionStep(
                icon: Icons.pan_tool_outlined,
                title: 'Show Your Hand',
                description:
                    "Immediately after 'GO!', clearly show your chosen move—Rock, Paper, or Scissors—to the camera.",
              ),
              _buildInstructionStep(
                icon: Icons.celebration_outlined,
                title: 'See the Result!',
                description:
                    "The AI makes its move at the same time, and the winner is declared instantly.",
              ),

              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 24),

              _buildInfoCard(
                icon: Icons.lightbulb_outline,
                title: 'A Quick Disclaimer',
                children: [
                  const TextSpan(
                    text:
                        'This app uses a machine learning model to recognize your hand gesture. For the best results:\n\n',
                  ),
                  const TextSpan(
                    text: ' • Hold your hand close and clear.\n',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text: ' • Ensure good lighting conditions.\n\n',
                  ),
                  const TextSpan(
                    text:
                        'Most of the time it works great, but sometimes it might not recognize your move. If that happens, just try again!',
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'How It Works',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),

              _buildInfoCard(
                icon: Icons.hub_outlined,
                title: 'In a Nutshell (The Simple Version)',
                children: [
                  const TextSpan(
                    text:
                        'The app uses your camera to see your hand. A custom-trained AI "brain" running directly on your phone analyzes the image in real-time to recognize the shapes of Rock, Paper, or Scissors.',
                  ),
                ],
              ),
              const SizedBox(height: 16),

              _buildInfoCard(
                icon: Icons.memory,
                title: 'For the Techies (The Prodigy Version)',
                children: [
                  const TextSpan(text: 'This app is built with '),
                  const TextSpan(
                    text: 'Flutter',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(text: '. It uses the '),
                  const TextSpan(
                    text: 'camera',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text:
                        ' plugin to get a live image stream.\n\nEach frame is converted from YUV to RGB, resized to 150x150, and normalized. This data is then fed into a ',
                  ),
                  const TextSpan(
                    text: 'TensorFlow Lite (TFLite)',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text:
                        ' image classification model which outputs the final prediction.',
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 24),

              _buildDeveloperInfoCard(),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6200EE),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'GOT IT',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeveloperInfoCard() {
    return Container(
      padding: const EdgeInsets.only(
        left: 20.0,
        top: 20.0,
        bottom: 20.0,
        right: 8.0,
      ),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.code, size: 28, color: Colors.grey[600]),
          const SizedBox(width: 16),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[800],
                  height: 1.6,
                ),
                children: [
                  const TextSpan(text: 'Developed By\n'),
                  const TextSpan(
                    text: 'Muhammed Musthafa S',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.email_outlined),
            color: const Color(0xFF6200EE),
            onPressed: _launchEmail,
            tooltip: 'Send an Email',
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionStep({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 32, color: const Color(0xFF6200EE)),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    color: Colors.grey[700],
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required List<TextSpan> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 28, color: Colors.grey[600]),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                RichText(
                  text: TextSpan(
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[800],
                      height: 1.6,
                    ),
                    children: children,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
