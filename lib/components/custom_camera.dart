import 'dart:io';
import 'dart:ui';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image/image.dart' as img;
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

class CameraScreen extends StatefulWidget {
  final CameraDescription camera;
  final Function(String) onCapturePhoto;

  const CameraScreen({
    super.key,
    required this.camera,
    required this.onCapturePhoto,
  });

  @override
  _CameraScreenState createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  final ProfileController profileController = Get.find<ProfileController>();
  late CameraController _controller;
  bool isCameraInitialized = false;
  late double boxSize;

  @override
  void initState() {
    super.initState();
    _controller = CameraController(widget.camera, ResolutionPreset.high);
    _checkPermissionAndInitializeCamera();
  }

  Future<void> _checkPermissionAndInitializeCamera() async {
    if (await Permission.camera.request().isGranted) {
      await _initializeCamera();
    } else {
      Get.snackbar("Permission Denied", "Camera access is required to take a photo.");
    }
  }

  Future<void> _initializeCamera() async {
    try {
      await _controller.initialize();
      setState(() {
        isCameraInitialized = true;
      });
    } catch (e) {
      print("Camera initialization error: $e");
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
  Future<void> _capturePhoto() async {
    if (!_controller.value.isInitialized) return;

    try {
      playShutterSound();
      final XFile rawImage = await _controller.takePicture();
      final File imageFile = File(rawImage.path);

      // 1) Read raw JPEG bytes
      final bytes = await imageFile.readAsBytes();

      // 2) Decode WITHOUT applying EXIF rotation
      //    (requires image package >=4.1.3)
      final img.Image? original = img.decodeJpg(bytes);
      if (original == null) {
        Get.snackbar("Error", "Could not process image");
        return;
      }
      final img.Image corrected = widget.camera.lensDirection == CameraLensDirection.front
          ? img.flipHorizontal(original)
          : original;

      // 3) The rest is identical to your expanded‐crop logic:

      final screenSize = MediaQuery.of(context).size;
      boxSize = screenSize.width * 0.7;

      final previewRatio = screenSize.width / screenSize.height;
      final imageRatio = corrected.width / corrected.height;

      double srcW, srcH;
      if (imageRatio > previewRatio) {
        srcH = original.height.toDouble();
        srcW = srcH * previewRatio;
      } else {
        srcW = original.width.toDouble();
        srcH = srcW / previewRatio;
      }
      final offsetX = ((corrected.width - srcW) / 2).round();
      final offsetY = ((corrected.height - srcH) / 2).round();
      final double scale = srcW / screenSize.width;
      final int cropSize = (boxSize * scale).round();
      final int cropX = offsetX + ((screenSize.width - boxSize) / 2 * scale).round();
      final int cropY = offsetY + ((screenSize.height - boxSize) / 2 * scale).round();

      // expand by margin
      final double marginFactor = 0.2;
      final int extra = (cropSize * marginFactor).round();
      final int x = (cropX - extra).clamp(0, corrected.width);
      final int y = (cropY - extra).clamp(0, corrected.height);
      final int w = (cropSize + extra * 2).clamp(0, corrected.width - x);
      final int h = (cropSize + extra * 2).clamp(0, corrected.height - y);

      final img.Image faceCrop = img.copyCrop(corrected, x: x, y: y, width: w, height: h);

      // 4) Save cropped image
      final String croppedPath = '${imageFile.parent.path}/face_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final File croppedFile = File(croppedPath)
        ..writeAsBytesSync(img.encodeJpg(faceCrop));

      widget.onCapturePhoto(croppedFile.path);
    } catch (e) {
      print('Error capturing/cropping image: $e');
      Get.snackbar("Error", "Failed to capture face image.");
    }
  }


  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    boxSize = screenWidth * 0.7;

    return Scaffold(
      body: isCameraInitialized
          ? Stack(
        children: [
          SizedBox(
            width: screenWidth,
            height: screenHeight,
            child: ClipRect(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: screenWidth,
                  height: screenHeight,
                  child: CameraPreview(_controller),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Stack(
              children: [
                BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
                  child: Container(color: Colors.transparent),
                ),
                ClipPath(
                  clipper: HoleClipper(boxSize),
                  child: Container(color: Colors.black.withOpacity(0.6)),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: headerText(),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: GestureDetector(
                onTap: _capturePhoto,
                child: Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: kWhiteColor,
                    border: Border.all(color: kGreyColor5, width: 8),
                  ),
                ),
              ),
            ),
          ),
        ],
      )
          : const Center(child: CircularProgressIndicator()),
    );
  }

  Widget headerText() {
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.05),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.05,
        width: MediaQuery.of(context).size.width * 0.9,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(6)),
          color: kBlueColor,
        ),
        child:  Row(
          children: [
            IconButton(onPressed: (){
              Get.back();
            }, icon:const Icon(Icons.close,color: kWhiteColor,)),
            const AppRegularTextView(
              text: 'Register Photo',
              textColor: kWhiteColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}

class HoleClipper extends CustomClipper<Path> {
  final double boxSize;
  HoleClipper(this.boxSize);

  @override
  Path getClip(Size size) {
    return Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(size.width / 2, size.height / 2),
          width: boxSize,
          height: boxSize,
        ),
        const Radius.circular(20),
      ))
      ..fillType = PathFillType.evenOdd;
  }

  @override
  bool shouldReclip(HoleClipper old) => true;
}
