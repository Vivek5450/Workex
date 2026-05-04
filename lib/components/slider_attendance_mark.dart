import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';

import '../utils/constant/app_constant.dart';

class SliderWidget extends StatelessWidget {
  final ProfileController profileController = Get.find<ProfileController>();
  final Function onCapturePhoto;
  final bool isClockOut;
  final Color sliderColor;
  final Color iconColor;
  final String text;
  final bool reverseDirection;

  SliderWidget({
    super.key,
    required this.onCapturePhoto,
    this.isClockOut = false,
    this.sliderColor = Colors.green,
    this.iconColor = Colors.green,
    this.text = "Swipe to CLOCK-IN",
    this.reverseDirection = false,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double containerWidth = screenWidth * 0.8;
    final double containerHeight = containerWidth * 0.2;
    final double iconWidth = containerWidth / 8;
    final double endPoint = containerWidth * 0.8;

    return Obx(
          () => profileController.isSliderHide.value
          ? const SizedBox.shrink()
          : Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 30),
          child: GestureDetector(
            onPanUpdate: (details) {
              final dx = reverseDirection ? -details.delta.dx : details.delta.dx;
              profileController.updatePosition(dx, endPoint);
            },
            onPanEnd: (_) {
              if (profileController.position.value >= endPoint) {
                profileController.isSliderHide.value = true;
                onCapturePhoto();
              } else {
                profileController.resetSlider();
              }
            },
            child: Obx(() {
              if (profileController.isCountingDown.value) {
                return const SizedBox.shrink();
              } else {
                return Container(
                  width: containerWidth,
                  height: containerHeight,
                  decoration: BoxDecoration(
                    color: sliderColor,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: AppRegularTextView(
                          text: text,
                          textColor: Colors.white,
                          fontSize: containerWidth * 0.05,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Obx(() {
                        double leftPos = reverseDirection
                            ? containerWidth - profileController.position.value - iconWidth
                            : profileController.position.value;
                        return Positioned(
                          left: leftPos,
                          top: containerHeight * 0.1,
                          bottom: containerHeight * 0.1,

                          child: Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Container(
                              width: iconWidth,
                              decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                color: Colors.white.withOpacity(0.2),
                              ),
                              child: Icon(
                                reverseDirection
                                    ? Icons.keyboard_return
                                    : Icons.exit_to_app_sharp,
                                color: iconColor,
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                );
              }
            }),
          ),
        ),
      ),
    );
  }
}
