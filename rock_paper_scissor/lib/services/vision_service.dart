import 'dart:developer';
import 'dart:typed_data';
import 'package:camera/camera.dart';
import 'package:image/image.dart' as img;
import 'package:rock_paper_scissor/core/detection_classes.dart';
import 'package:rock_paper_scissor/utils/image_utils.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class VisionService {
  VisionService._();
  static final VisionService instance = VisionService._();

  Interpreter? _interpreter;
  bool _isLoaded = false;

  bool get isLoaded => _isLoaded;

  Future<void> initialize() async {
    if (_isLoaded) {
      log('VisionService is already initialized.');
      return;
    }
    try {
      _interpreter = await Interpreter.fromAsset(
        "assets/models/model.tflite",
        options: InterpreterOptions()..threads = 4,
      );
      _interpreter!.allocateTensors();
      _isLoaded = true;
      log('TFLite model loaded and initialized.');
    } catch (e) {
      log("Error while creating interpreter: $e");
    }
  }

  Future<DetectionClasses> predictMove(CameraImage cameraImage) async {
    if (_interpreter == null) throw Exception("Interpreter not initialized");
    final img.Image convertedImage = ImageUtils.convertYUV420ToImage(
      cameraImage,
    );
    final img.Image resizedImage = img.copyResize(
      convertedImage,
      width: 150,
      height: 150,
    );
    final Float32List inputBytes = _imageToByteList(resizedImage);
    final input = inputBytes.reshape([1, 150, 150, 3]);
    final output = Float32List(1 * 4).reshape([1, 4]);
    _interpreter!.run(input, output);
    final predictionResult = output[0] as List<double>;
    double maxElement = predictionResult.reduce((a, b) => a > b ? a : b);
    return DetectionClasses.values[predictionResult.indexOf(maxElement)];
  }

  Float32List _imageToByteList(img.Image image) {
    var convertedBytes = Float32List(1 * 150 * 150 * 3);
    var buffer = Float32List.view(convertedBytes.buffer);
    int pixelIndex = 0;
    for (var i = 0; i < 150; i++) {
      for (var j = 0; j < 150; j++) {
        var pixel = image.getPixel(j, i);
        buffer[pixelIndex++] = pixel.r / 127.5 - 1.0;
        buffer[pixelIndex++] = pixel.g / 127.5 - 1.0;
        buffer[pixelIndex++] = pixel.b / 127.5 - 1.0;
      }
    }
    return convertedBytes;
  }

  void close() {
    _interpreter?.close();
    _isLoaded = false;
  }
}
