import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:audioplayers/audioplayers.dart';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:swipeable_button_view/swipeable_button_view.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/pages/selfie_view/preview_selfie_view.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:image/image.dart' as img;

class FaceCameraScreen extends StatefulWidget {
  final CameraDescription camera;

  const FaceCameraScreen({super.key, required this.camera});

  @override
  State<FaceCameraScreen> createState() => _FaceCameraScreenState();
}

class _FaceCameraScreenState extends State<FaceCameraScreen> {
  CameraController? _cameraController;
  bool _isDetecting = false;
  final AudioPlayer _audioPlayer = AudioPlayer();
  DashboardController controller = Get.find<DashboardController>();
  FaceDetector _faceDetector = FaceDetector(
    options: FaceDetectorOptions(performanceMode: FaceDetectorMode.fast),
  );

  Timer? _countdownTimer;

  final boxSize = 300.0;

  @override
  void initState() {
    super.initState();
    controller.isCameraInitializing.value = true;
    controller.hasSwiped.value = false;
    controller.showSwipeView.value = true;
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final status = await Permission.camera.request();
    if (!status.isGranted) {
      print("Camera permission denied");
      Get.snackbar(
          "Error", "Camera permission is required to use this feature");

      controller.isCameraInitializing.value = false;
      return;
    }

    try {
      _cameraController = CameraController(
        widget.camera,
        ResolutionPreset.low,
        enableAudio: false,
      );
      await _cameraController!.initialize();
      if (!mounted) return;

      controller.isCameraInitializing.value = false;
    } catch (e) {
      print("Error initializing camera: $e");

      controller.isCameraInitializing.value = false;
    }
  }

  void _processCameraImage(CameraImage image) async {
    if (_isDetecting) return;
    _isDetecting = true;

    try {
      final inputImage = await _convertCameraImage(image, widget.camera);
      final faces = await _faceDetector.processImage(inputImage);

      if (faces.isNotEmpty) {
        final face = faces[0];
        final boundingBox = face.boundingBox;

        final boxCenterX = image.width / 2;
        final boxCenterY = image.height / 2;

        final faceCenterX = boundingBox.center.dx;
        final faceCenterY = boundingBox.center.dy;

        final halfBox = boxSize / 2;

        if (faceCenterX > boxCenterX - halfBox &&
            faceCenterX < boxCenterX + halfBox &&
            faceCenterY > boxCenterY - halfBox &&
            faceCenterY < boxCenterY + halfBox) {
          if (!controller.faceInsideBox.value) {
            controller.faceInsideBox.value = true;
            _startCountdown();
          }
        } else {
          controller.faceInsideBox.value = false;
          _stopCountdown();
        }
      } else {
        controller.faceInsideBox.value = false;
        _stopCountdown();
      }
    } catch (e, stackTrace) {
      print("Error detecting face: $e");
      print("Stack trace: $stackTrace");
    }

    await Future.delayed(const Duration(milliseconds: 100));
    _isDetecting = false;
  }

  Future<InputImage> _convertCameraImage(
      CameraImage image, CameraDescription camera) async {
    final imageRotation =
        InputImageRotationValue.fromRawValue(camera.sensorOrientation) ??
            InputImageRotation.rotation0deg;

    if (Platform.isAndroid) {
      final bytes = await _convertYUV420ToNV21(image);
      final inputImageData = InputImageMetadata(
        size: Size(image.width.toDouble(), image.height.toDouble()),
        rotation: imageRotation,
        format: InputImageFormat.nv21,
        bytesPerRow: image.planes.first.bytesPerRow,
      );
      return InputImage.fromBytes(bytes: bytes, metadata: inputImageData);
    } else {
      // iOS - use the bytes directly from first plane
      final bytes = image.planes.first.bytes;
      final inputImageData = InputImageMetadata(
        size: Size(image.width.toDouble(), image.height.toDouble()),
        rotation: imageRotation,
        format: InputImageFormat.bgra8888,
        bytesPerRow: image.planes.first.bytesPerRow,
      );
      return InputImage.fromBytes(bytes: bytes, metadata: inputImageData);
    }
  }

  Future<Uint8List> _convertYUV420ToNV21(CameraImage image) async {
    final int width = image.width;
    final int height = image.height;

    // Extract Y, U, V planes
    final Uint8List yPlane = image.planes[0].bytes;
    final Uint8List uPlane = image.planes[1].bytes;
    final Uint8List vPlane = image.planes[2].bytes;

    // Calculate sizes
    final int ySize = width * height;
    final int uvSize = (width * height) ~/ 4; // For 4:2:0 subsampling

    // Create NV21 buffer
    final Uint8List nv21 = Uint8List(ySize + 2 * uvSize);

    // Copy Y plane directly
    nv21.setRange(0, ySize, yPlane);

    // Interleave VU for NV21 (VU order instead of UV)
    for (int i = 0; i < uvSize; i++) {
      nv21[ySize + 2 * i] = vPlane[i]; // V
      nv21[ySize + 2 * i + 1] = uPlane[i]; // U
    }

    return nv21;
  }
  void playBeepSound() async {
    try {
      await _audioPlayer.play(AssetSource("sounds/beep.mp3"));
    } catch (e) {
      print("Error playing beep: $e");
    }
  }

  Future<void> playShutterSound() async {
    const MethodChannel channel = MethodChannel('camera/sound');
    try {
      await channel.invokeMethod('playShutterSound');
    } catch (e) {
      print("Error playing shutter sound: $e");
    }
  }
  void _startCountdown() {
    if (_countdownTimer != null && _countdownTimer!.isActive) return;
    print("Timer Started");
    // If countdown was already started before, continue from that value.
    controller.isCountdownRunning.value = true;

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // If countdown is still running, decrement the time
      if (controller.countdown.value > 0) {
        controller.countdown.value--;
        playBeepSound();
      } else {
        controller.isCountdownRunning.value = false;
        timer.cancel();
        _capturePhoto(); // Capture the photo once countdown reaches 0
      }
    });
  }

  void _stopCountdown() {
    if (_countdownTimer != null) {
      _countdownTimer!.cancel();
      controller.countdown.value = 3;
      controller.isCountdownRunning.value = false;
    }
  }

  Future<void> _capturePhoto() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      print("Camera controller not initialized");
      return;
    }

    try {
      playShutterSound();
      _stopCountdown();
      controller.isCountdownRunning.value = false;

      final file = await _cameraController!.takePicture();
      print("📸 Image saved to: ${file.path}");

      // Read and process image to correct mirroring
      final bytes = await File(file.path).readAsBytes();
      img.Image? captured = img.decodeImage(bytes);
      if (captured == null) {
        print("❌ Failed to decode image");
        return;
      }

      // Flip only for front camera
      if (widget.camera.lensDirection == CameraLensDirection.front) {
        captured = img.flipHorizontal(captured);
      }

      // Ensure it's vertically upright (portrait)
      if (captured.width > captured.height) {
        captured = img.copyRotate(captured, angle: 90);
      }

      // Save fixed image
      final fixedPath = file.path.replaceAll('.jpg', '_fixed.jpg');
      final fixedFile = File(fixedPath);
      await fixedFile.writeAsBytes(img.encodeJpg(captured));

      controller.showSwipeView.value = false;
      await _cameraController!.stopImageStream();
      print("✅ Camera image stream stopped");

      await _faceDetector.close();

      final imagePath = await Get.to<String>(() => PreviewSelfie(
        imagePath: fixedPath,
        isFromAttendance: true,
      ));

      if (imagePath == null || imagePath.isEmpty) {
        await _restartFaceDetection();
      } else {
        Get.back(result: imagePath);
      }
    } catch (e) {
      print("❌ Error capturing photo: $e");
    }
  }

  Future<void> _restartFaceDetection() async {
    print("🔄 Restarting face detection...");
    // ⚡ Re-initialize the face detector
    _faceDetector = FaceDetector(
      options: FaceDetectorOptions(
        enableContours: true,
        enableClassification: true,
      ),
    );

    // ⚡ Restart the camera stream
    await _cameraController!.startImageStream(_processCameraImage);

    // ⚡ Restart the countdown if needed
    controller.isCountdownRunning.value = true;
    _startCountdown(); // <--- if you have a method to start timer
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _faceDetector.close();
    _stopCountdown();
    controller.isCameraInitializing.value = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isCameraInitializing.value ||
          _cameraController == null ||
          !_cameraController!.value.isInitialized) {
        return const Scaffold(
          backgroundColor: Colors.black,
          body: Center(child: CircularProgressIndicator()),
        );
      }

      return Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;
            final screenHeight = constraints.maxHeight;

            return Stack(
              fit: StackFit.expand,
              children: [
                // Camera Preview
                Positioned.fill(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _cameraController!.value.previewSize!.height,
                      height: _cameraController!.value.previewSize!.width,
                      child: CameraPreview(_cameraController!),
                    ),
                  ),
                ),

                // Blurred Overlay with Transparent Cutout
                Positioned.fill(
                  child: CustomPaint(
                    painter: HolePainter(
                      center: Offset(screenWidth / 2, screenHeight / 2),
                      holeSize: Size(boxSize, boxSize),
                    ),
                  ),
                ),

                // Header
                Center(
                  child: SafeArea(
                    child: Column(
                      children: [
                        Obx(() => headerText()),
                        Obx(() {
                          return controller.isCountdownRunning.value &&
                                  controller.hasSwiped.value
                              ? Center(
                                  child: Text(
                                    controller.countdown.value.toString(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 48,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink();
                        }),
                      ],
                    ),
                  ),
                ),

                Obx(() {
                  return controller.showSwipeView.value
                      ? Positioned(
                          bottom: 50,
                          left: 16,
                          right: 16,
                          child: SwipeableButtonView(
                            buttonText: controller.showClockOut.value
                                ? "Swipe to Clock-Out"
                                : "Swipe to Clock-In",
                            buttonWidget: const Icon(Icons.login),
                            activeColor: controller.showClockOut.value
                                ? kWarningColor
                                : Colors.green,
                            isFinished: controller.hasSwiped.value,
                            onWaitingProcess: () {
                              controller.showSwipeView.value = false;
                              Future.delayed(const Duration(milliseconds: 300),
                                  () {
                                print("onWaitingProcess ");
                                controller.hasSwiped.value = true;
                                _cameraController!
                                    .startImageStream(_processCameraImage);
                                if (!controller.isCountdownRunning.value) {
                                  _startCountdown(); // Ensure countdown starts after the swipe.
                                }
                              });
                            },
                            onFinish: () {
                              print("onFinish");
                              controller.showSwipeView.value =
                                  false; // Hide the swipe view after the swipe is finished.
                              if (!controller.isCountdownRunning.value) {
                                _startCountdown(); // Ensure countdown starts after the swipe.
                              }
                            },
                          ),
                        )
                      : const SizedBox
                          .shrink(); // Hide the widget when the flag is false.
                })

                // Slider button (capture trigger)
              ],
            );
          },
        ),
      );
    });
  }

  Widget headerText() {
    String displayText = 'Face Attendance Mode';
    if (controller.hasSwiped.value) {
      if (controller.faceInsideBox.value) {
        displayText = 'Face detected in position';
      } else {
        displayText = 'Please position your face into square';
      }
    }
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(6)),
        color: controller.hasSwiped.value
            ? (controller.faceInsideBox.value ? Colors.green : Colors.red)
            : Colors.blue,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              Get.back();
              controller.isClockInStarted.value = false;
            },
            icon: const Icon(Icons.close, color: kWhiteColor),
          ),
          const SizedBox(width: 5),
          AppRegularTextView(
            text: displayText,
            textColor: kWhiteColor,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }
}

class HolePainter extends CustomPainter {
  final Offset center;
  final Size holeSize;

  HolePainter({required this.center, required this.holeSize});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withOpacity(0.6)
      ..style = PaintingStyle.fill;

    final holeRect = Rect.fromCenter(
        center: center, width: holeSize.width, height: holeSize.height);
    final path = Path.combine(
      PathOperation.difference,
      Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height)),
      Path()..addRRect(RRect.fromRectXY(holeRect, 10, 10)),
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
