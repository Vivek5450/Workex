import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart'; // Only if you're using SVGs

class NoInternetScreen extends StatefulWidget {
  const NoInternetScreen({super.key});

  @override
  State<NoInternetScreen> createState() => _NoInternetScreenState();
}

class _NoInternetScreenState extends State<NoInternetScreen> {

  late Timer _timer;

  @override
  void initState() {
    super.initState();

    // Every 2 seconds, try to ping a known host:
    _timer = Timer.periodic(const Duration(seconds: 2), (_) async {
      if (await _hasInternetAccess()) {
        _timer.cancel();
        // Pop this screen off the GetX stack:
        if (Get.currentRoute == '/NoInternetScreen') {
          Get.back();
        }
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Future<bool> _hasInternetAccess() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Replace this with your actual asset
                SizedBox(
                  height: 400,
                  width: 400,
                  child: Image.asset('assets/images/no_internet.jpeg'), // Use your image here
                  // Or SvgPicture.asset('assets/no_internet.svg') if it's an SVG
                ),
                const SizedBox(height: 20),
                const Text(
                  'OOPS!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2C3E50), // Dark blue
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'No internet connection found, Please\ncheck your connection.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w300,
                    color: kBlueGreyColor5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
