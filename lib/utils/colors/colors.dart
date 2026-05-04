import 'package:flutter/material.dart';

Color kPrimaryColor = kCardBgColor;
Color kPrimaryColor2 = const Color(0xff60a89b);
const Color appBlue = Color(0XFF0284A6);
Color kPrimaryColor3 = const Color(0xCCEBF8FF);
Color kPrimaryDarkColor = const Color(0xff006B86);
const kSecondaryColor = Color(0xffeef6f8);

const kWhiteColor = Color(0xffffffff);

const kWarningColor = Color(0xffcc3300);

const kSecondaryDarkColor = Color(0xff201d49);
const kBlueColor = Color(0xFF2269ff);
const kCardBgColor = Color(0xFF373656);
const kHeaderBgColor = Color(0xffd1d0d9);
const kOffWhiteColor = Color(0xfff5f4f6);
const kSecondaryTextColor = Color(0xff004d40);

final kGreyColor = Colors.grey.shade50;
final kGreyColor1 = Colors.grey.shade100;
final kGreyColor2 = Colors.grey.shade200;
final kGreyColor3 = Colors.grey.shade300;
final kGreyColor4 = Colors.grey.shade400;
final kGreyColor5 = Colors.grey.shade500;
final kGreyColor6 = Colors.grey.shade600;
final kGreyColor7 = Colors.grey.shade700;
final kGreyColor8 = Colors.grey.shade800;
final kGreyColor9 = Colors.grey.shade900;

final kBlueGreyColor = Colors.blueGrey.shade50;
final kBlueGreyColor1 = Colors.blueGrey.shade100;
final kBlueGreyColor2 = Colors.blueGrey.shade200;
final kBlueGreyColor3 = Colors.blueGrey.shade300;
final kBlueGreyColor4 = Colors.blueGrey.shade400;
final kBlueGreyColor5 = Colors.blueGrey.shade500;
final kBlueGreyColor6 = Colors.blueGrey.shade600;
final kBlueGreyColor7 = Colors.blueGrey.shade700;
final kBlueGreyColor8 = Colors.blueGrey.shade800;

const kBlue = Colors.blue;
final kBlueColor5 = Colors.blue.shade50;

final kBlueIndigoColor7 = Colors.indigo.shade700;
const kLoginTitleColor = Color(0xff373657);


const kSkillCardBGColor = Color(0xff3a3591);
const kBlueBGLightColor = Color(0xfffcfcff);
const whiteTextColor = Color(0xffffffff);
const Color bluishGray = Color(0xFF8F9BB3);
const kPinkColor = Color(0xffc51162);
const kOrangeColor = Color(0xffff803b);
final kOrangeColor8 = Colors.orange.shade800;
const kGreenColor = Color(0xff00D58B);
const kButtonGreenColor = Color.fromARGB(255,71, 213, 138);
final kGreenColor9 = Colors.green.shade900;
final kGreenColor5 = Colors.green.shade500;
final kGreenColor7 = Colors.green.shade700;
final kGreenColor4 = Colors.green.shade400;
final kGreenColor1 = Colors.green.shade100;
const kTextBlackColor = Color(0xFF000000);
const kYellow = Colors.yellow;
const kApplyButtonGreen = Color.fromARGB(255, 1, 213, 139);
const kApplyCardColor = Color.fromARGB(255, 243, 246, 253);
const kDoneButtonColor = Color.fromARGB(255, 255, 107, 133);
const kTimePickerColor = Color.fromARGB(255, 251, 210, 209);
const kBgTimeColor = Color.fromARGB(255, 245, 66, 67);
const kContainerColor = Color.fromARGB(255, 236, 238, 253);
const kTileColor = Color.fromARGB(255, 248, 248, 248);
const kRedCoral = Color.fromARGB(255, 244, 85, 82);
// const kBgCardColor = Color.fromARGB(255, 240, 241, 255);
const kBgCardColor = Color(0x124884FF);
const kShiftBgCardColor = Color(0xFFF9F9F9);
const kCodeBgColor = Color(0xFFEBF1FF);



const kTransparentColor = Colors.transparent;

final kBoxShadow =
    BoxShadow(color: kGreyColor3, offset: const Offset(1, 3), blurRadius: 8);

final kBoxShadow2 = BoxShadow(
  color: kGreyColor6.withOpacity(0.3),
  offset: const Offset(0, 4),
  blurRadius: 5.0,
);

BoxDecoration kBoxDecoration({Color? color, double? radius}) {
  return BoxDecoration(
    color: color ?? kWhiteColor,
    borderRadius: BorderRadius.circular(radius ?? 8),
    boxShadow: [kCardShadow],
  );
}

final kCardShadow = BoxShadow(
    color: Colors.grey.shade300, offset: const Offset(0, 3), blurRadius: 5);
