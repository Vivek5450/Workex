import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:workex_jobs_flutter/controller/my_leave_controller.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/theme/text_style.dart';
import 'package:get/get.dart';
import 'constant/image_constant.dart';

class Utils {
  void showSnackBar({required BuildContext context, required String message}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  static void showToastMessage({required String message}) {
    Fluttertoast.showToast(msg: message);
  }

  Widget buildLoadingView() {
    return Center(
      child: Image.asset(
        Assets.icAppLogo,
        fit: BoxFit.cover,
      ),
    );
  }

  void showConfirmationDialog(
      {required BuildContext context,
      required VoidCallback onConfirm,
      required String yesClickText,
      required String noClickText,
      required String content}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            content,
            style: kBold0BlackTextStyle(fontSize: 15),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                noClickText,
                style: kBold0BlackTextStyle(fontSize: 14),
              ),
            ),
            TextButton(
              onPressed: () {
                onConfirm();
              },
              child: Text(yesClickText,
                  style: kBold0BlackTextStyle(fontSize: 14, color: kBlueColor)),
            ),
          ],
        );
      },
    );
  }

  Future<Map<String, dynamic>> getCurrentLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception("Location permissions are denied");
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception("Location permissions are permanently denied");
      }

      // Get the current position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Reverse geocode to get address details
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final Placemark place = placemarks.first;

        // Create a structured address map
        return {
          'latitude': position.latitude,
          'longitude': position.longitude,
          'city': place.locality,
          'locality': place.subLocality,
          'state': place.administrativeArea,
          'street': place.street,
          'zip': place.postalCode,
        };
      } else {
        throw Exception("No placemarks found");
      }
    } catch (e) {
      throw Exception("Error fetching location: $e");
    }
  }

  String formatDate(String dateStr) {
    try {
      dateStr = dateStr.trim();
      DateTime date = DateTime.parse(dateStr);
      String formattedDate = DateFormat('dd MMM, yyyy').format(date);

      return formattedDate;
    } catch (e) {
      return 'Invalid date format: $e';
    }
  }

  String getCurrentTime() {
    DateTime now = DateTime.now();
    String formattedTime = DateFormat('hh:mm a').format(now);
    String timeWithLowerCaseAmPm = formattedTime.toLowerCase();

    return timeWithLowerCaseAmPm;
  }

  String getCurrentDate() {
    DateTime now = DateTime.now();

    String formattedDate = DateFormat('EEE, dd MMMM').format(now);

    return formattedDate;
  }

  String convertGmtToIst(String gmtTime) {
    try {
      if (gmtTime.isEmpty || gmtTime.trim().isEmpty) {
        throw const FormatException("Empty or invalid GMT time string");
      }

      // Parse the GMT time into a DateTime object
      DateTime gmtDateTime = DateFormat("HH:mm:ss").parseUTC(gmtTime);

      // Add 5 hours and 30 minutes to convert to IST
      DateTime istDateTime =
          gmtDateTime.add(const Duration(hours: 5, minutes: 30));

      // Format the IST time as 'hh:mm a'
      String formattedIstTime = DateFormat('hh:mm a').format(istDateTime);

      return formattedIstTime.toLowerCase();
    } catch (e) {
      return "Invalid";
    }
  }

  Future<String?> getDeviceId() async {
    final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      // Android
      AndroidDeviceInfo androidInfo = await deviceInfoPlugin.androidInfo;
      return androidInfo.id; // Returns the hardware ID.
    } else if (Platform.isIOS) {
      // iOS
      IosDeviceInfo iosInfo = await deviceInfoPlugin.iosInfo;
      return iosInfo
          .identifierForVendor; // Returns the unique identifier for iOS devices.
    } else {
      return null; // Unsupported platform
    }
  }

  Future<String?> getFirebaseInstallationId() async {
    try {
      final String installationId =
          await FirebaseInstallations.instance.getId();
      return installationId;
    } catch (e, stackTrace) {
      // Log the exception to Crashlytics
      print("Error getting Firebase Installation ID: $e");

      return null;
    }
  }

  Future<String> getDeviceModel() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.model; // Returns Android device model
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.utsname.machine; // Returns iOS device model
    } else {
      return '';
    }
  }

  String getUserRole(String role) {
    if (role == Role.businessStaff.name) {
      return 'EMPLOYEE';
    }

    if (role == Role.employee.name) {
      return 'EMPLOYEE';
    }

    return 'EMPLOYEE';
  }

  String getBusinessRoleSelected(String roleName) {
    if (roleName == 'BUSINESS_OWNER') {
      return LocalizationService.strings.label_business_owner;
    } else if (roleName == 'BUSINESS_MANAGER') {
      return LocalizationService.strings.label_business_manager;
    } else if (roleName == 'BUSINESS_STAFF') {
      return LocalizationService.strings.label_business_staff;
    } else {
      return LocalizationService.strings.label_candidate_account;
    }
  }

  String getDescription(String companyName) {
    switch (companyName) {
      case 'BUSINESS_OWNER':
        return LocalizationService.strings.label_business_owner_desc;
      case 'BUSINESS_MANAGER':
        return LocalizationService.strings.label_business_manager_desc;
      case 'BUSINESS_STAFF':
        return LocalizationService.strings.label_business_staff_desc;
      default:
        return LocalizationService.strings.label_candidate_account_desc;
    }
  }

  static Future<void> signOut() async {
    //Todo(RP):Needs to make API Signout here.
  }

  Future<bool> checkAndRequestLocationPermission() async {
    LocationPermission permission;
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permission denied permanently, navigate to settings
        print('Location permissions are permanently denied');
        return false;
      } else if (permission == LocationPermission.deniedForever) {
        // Permission denied forever, navigate to settings
        print('Location permissions are permanently denied');
        return false;
      } else {
        // Permission granted
        print('Location permissions granted');
        return true;
      }
    } else {
      // Permission already granted
      print('Location permissions already granted');
      return true;
    }
  }

  static void showInvalidStaffAccountDialog() {
    Get.defaultDialog(
      title: 'Login Error',
      middleText:
          "This account is not linked to a valid staff profile. Kindly reach out to your administrator.",
      backgroundColor: Colors.white,
      titleStyle: const TextStyle(
        color: Colors.red,
        fontWeight: FontWeight.bold,
      ),
      middleTextStyle: const TextStyle(fontSize: 16),
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      radius: 5,
      textConfirm: 'OK',
      confirmTextColor: kWhiteColor,
      onConfirm: () => Get.back(),
      buttonColor: kGreenColor,
    );
  }

}
