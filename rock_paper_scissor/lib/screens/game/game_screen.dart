import 'dart:async';
import 'dart:developer' as developer;
import 'dart:ui';
import 'dart:math';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:rock_paper_scissor/core/detection_classes.dart';
import 'package:rock_paper_scissor/services/vision_service.dart';

enum GameState { initial, countdown, processing, result }

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<CameraDescription> _cameras;
  CameraController? _cameraController;
  Timer? _countdownTimer;
  GameState _gameState = GameState.initial;
  bool _isPermissionGranted = false;
  bool _captureFrame = false;
  int _playerScore = 0;
  int _computerScore = 0;
  String _countdownText = '';
  String? _playerMove;
  String? _computerMove;
  String _resultMessage = '';
  bool get _isModelLoaded => VisionService.instance.isLoaded;
  bool get _isCameraInitialized =>
      _cameraController?.value.isInitialized ?? false;
  bool _disclaimerShown = false;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    final status = await Permission.camera.request();
    if (!status.isGranted) {
      setState(() {
        _isPermissionGranted = false;
      });
      return;
    }
    setState(() {
      _isPermissionGranted = true;
    });
    _cameras = await availableCameras();
    _cameraController = CameraController(
      _cameras.firstWhere((c) => c.lensDirection == CameraLensDirection.front),
      ResolutionPreset.medium,
      enableAudio: false,
    );
    _cameraController!
        .initialize()
        .then((_) {
          if (!mounted) return;

          if (!_disclaimerShown) {
            _showDisclaimerDialog();
            setState(() {
              _disclaimerShown = true;
            });
          }

          _cameraController!.startImageStream(_processFrame);
          setState(() {});
        })
        // ignore: invalid_return_type_for_catch_error
        .catchError((e) => developer.log("Error initializing camera: $e"));
  }

  Future<void> _processFrame(CameraImage image) async {
    if (!_captureFrame || !_isModelLoaded) return;
    _captureFrame = false;

    final result = await VisionService.instance.predictMove(image);
    String detectedMove = result.label;

    developer.log('Player move detected: $detectedMove');
    _getComputerMove(detectedMove);
  }

  void _startGame() {
    if (_gameState != GameState.initial) return;
    setState(() {
      _gameState = GameState.countdown;
    });
    _runCountdown();
  }

  void _runCountdown() {
    int count = 3;
    setState(() {
      _countdownText = count.toString();
    });
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (count > 1) {
        count--;
        setState(() {
          _countdownText = count.toString();
        });
      } else {
        timer.cancel();
        setState(() {
          _countdownText = 'GO!';
        });
        Future.delayed(const Duration(milliseconds: 500), () {
          setState(() {
            _captureFrame = true;
            _gameState = GameState.processing;
          });
        });
      }
    });
  }

  void _getComputerMove(String playerMove) {
    final moves = ['rock', 'paper', 'scissors'];
    final computerMove = moves[Random().nextInt(moves.length)];
    _determineWinner(playerMove, computerMove);
  }

  void _determineWinner(String playerMove, String computerMove) {
    if (playerMove == 'none') {
      setState(() {
        _gameState = GameState.result;
        _resultMessage = 'Move not detected!\nTry holding your hand closer.';
        _playerMove = 'none';
        _computerMove = 'none';
      });
      Timer(const Duration(milliseconds: 2500), () {
        if (mounted) _resetGame();
      });
      return;
    }

    String message;
    if (playerMove == computerMove) {
      message = "It's a Draw!";
    } else if ((playerMove == 'rock' && computerMove == 'scissors') ||
        (playerMove == 'paper' && computerMove == 'rock') ||
        (playerMove == 'scissors' && computerMove == 'paper')) {
      message = 'You Win!';
      setState(() {
        _playerScore++;
      });
    } else {
      message = 'You Lose!';
      setState(() {
        _computerScore++;
      });
    }

    setState(() {
      _playerMove = playerMove;
      _computerMove = computerMove;
      _resultMessage = message;
      _gameState = GameState.result;
    });
  }

  void _resetGame() {
    setState(() {
      _gameState = GameState.initial;
      _playerMove = null;
      _computerMove = null;
      _resultMessage = '';
      _countdownText = '';
    });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _cameraController?.stopImageStream();
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: _buildUI()),
    );
  }

  Widget _buildUI() {
    if (!_isPermissionGranted) {
      return const Center(child: Text('Please grant camera permission.'));
    }
    if (!_isCameraInitialized || !_isModelLoaded) {
      return const Center(child: CircularProgressIndicator());
    }
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildScoreHeader(),
              const SizedBox(height: 16),
              _buildCameraView(),
              const SizedBox(height: 16),
              _buildComputerView(),
              const SizedBox(height: 16),
              _buildActionButton(),
            ],
          ),
        ),
        _buildCountdownOverlay(),
        _buildBackButton(),
        _buildHelpButton(),
      ],
    );
  }

  void _showDisclaimerDialog() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Row(
              children: [
                const Icon(Icons.info_outline, color: Color(0xFF6200EE)),
                const SizedBox(width: 10),
                Text(
                  'Quick Tip',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            content: Text(
              'The AI model does its best, but can sometimes make mistakes or not detect a move. Please hold your hand steady and clear for the best results.',
              style: GoogleFonts.poppins(fontSize: 15),
            ),
            actions: <Widget>[
              TextButton(
                child: Text(
                  'UNDERSTOOD',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF6200EE),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    });
  }

  Widget _buildScoreHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              Text(
                'YOU',
                style: GoogleFonts.poppins(
                  color: Colors.grey[600],
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _playerScore.toString(),
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Text(
          ':',
          style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        Expanded(
          child: Column(
            children: [
              Text(
                'AI',
                style: GoogleFonts.poppins(
                  color: Colors.grey[600],
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _computerScore.toString(),
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBackButton() {
    return Positioned(
      top: 16,
      left: 16,
      child: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
        onPressed: () => Navigator.of(context).pop(),
      ),
    );
  }

  Widget _buildHelpButton() {
    return Positioned(
      top: 16,
      right: 16,
      child: IconButton(
        icon: const Icon(Icons.help_outline, color: Colors.black),
        onPressed: () => Navigator.of(context).pushNamed('/guide'),
      ),
    );
  }

  Widget _buildCameraView() {
    return Expanded(
      flex: 5,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.0),
        child: SizedBox(
          width: double.infinity,
          child: FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: _cameraController!.value.previewSize!.height,
              height: _cameraController!.value.previewSize!.width,
              child: CameraPreview(_cameraController!),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildComputerView() {
    Color bgColor = Colors.grey[200]!;
    if (_gameState == GameState.result) {
      if (_resultMessage == 'You Win!')
        bgColor = Colors.green.shade100;
      else if (_resultMessage == 'You Lose!')
        bgColor = Colors.red.shade100;
      else if (_resultMessage == "It's a Draw!")
        bgColor = Colors.blue.shade100;
    }

    return Expanded(
      flex: 4,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: double.infinity,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(24.0),
        ),
        child: Center(child: _buildComputerContent()),
      ),
    );
  }

  Widget _buildComputerContent() {
    if (_gameState == GameState.result) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              _resultMessage,
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
            if (_playerMove != 'none')
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildMoveDisplay('YOU', _playerMove),
                  _buildMoveDisplay('AI', _computerMove),
                ],
              ),
          ],
        ),
      );
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "COMPUTER'S MOVE",
          style: GoogleFonts.poppins(
            color: Colors.grey[600],
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 20),
        Icon(Icons.smart_toy_outlined, size: 80, color: Colors.grey[400]),
      ],
    );
  }

  Widget _buildMoveDisplay(String title, String? move) {
    return Column(
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]),
        ),
        const SizedBox(height: 8),
        Text(
          move?.toUpperCase() ?? '?',
          style: GoogleFonts.poppins(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton() {
    final bool isVisible =
        _gameState == GameState.initial || _gameState == GameState.result;
    final String text = _gameState == GameState.initial
        ? 'START GAME'
        : 'PLAY AGAIN';
    final VoidCallback onPressed = _gameState == GameState.initial
        ? _startGame
        : _resetGame;

    final bool isEnabled =
        _playerMove != 'none' || _gameState == GameState.initial;

    return AnimatedOpacity(
      opacity: isVisible ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 300),
      child: isVisible
          ? ElevatedButton(
              onPressed: isEnabled ? onPressed : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6200EE),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                disabledBackgroundColor: Colors.grey[400],
              ),
              child: Text(
                text,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : const SizedBox(height: 50),
    );
  }

  Widget _buildCountdownOverlay() {
    return Visibility(
      visible: _gameState == GameState.countdown,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
        child: Container(
          color: Colors.black.withOpacity(0.3),
          child: Center(
            child: Text(
              _countdownText,
              style: GoogleFonts.poppins(
                fontSize: 150,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                shadows: [const Shadow(blurRadius: 20, color: Colors.black54)],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
