import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

var kDefaultTextStyle = ({
  Color? color,
  double? fontSize,
  FontWeight? fontWeight,
  FontStyle? fontStyle,
}) =>
    TextStyle(
      fontFamily: 'Sans',
      color: color ?? kTextBlackColor,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
    );

TextStyle kNormal00TextStyle({
  Color? color,
  double? fontSize,
}) {
  return kDefaultTextStyle(
      color: color ?? kTextBlackColor,
      fontWeight: FontWeight.w400,
      fontSize: fontSize ?? 11);
}

TextStyle kNormal0TextStyle({
  Color? color,
  double? fontSize,
}) {
  return kDefaultTextStyle(
      color: color ?? kTextBlackColor,
      fontWeight: FontWeight.w400,
      fontSize: fontSize ?? 12);
}

TextStyle kNormal0BlackTextStyle({
  Color? color,
  double? fontSize,
}) {
  return kDefaultTextStyle(
      color: color ?? kTextBlackColor,
      fontWeight: FontWeight.w400,
      fontSize: fontSize ?? 14);
}

TextStyle kNormalBlackTextStyle({
  Color? color,
  double? fontSize,
}) {
  return kDefaultTextStyle(
      color: color ?? kTextBlackColor,
      fontWeight: FontWeight.w400,
      fontSize: fontSize ?? 16);
}

TextStyle kNormal1BlackTextStyle({
  Color? color,
  double? fontSize,
}) {
  return kDefaultTextStyle(
      color: color ?? kTextBlackColor,
      fontWeight: FontWeight.w400,
      fontSize: fontSize ?? 16);
}

TextStyle kNormal2BlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    color: color ?? kTextBlackColor,
    fontWeight: FontWeight.w400,
  );
}

TextStyle kNormal3BlackTextStyle({
  Color? color,
  double? fontSize,
}) {
  return kDefaultTextStyle(
    color: color ?? kTextBlackColor,
    fontSize: fontSize ?? 25,
    fontWeight: FontWeight.w400,
  );
}

TextStyle kMedium0BlackTextStyle({
  Color? color,
  double? fontSize,
}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w500,
    color: color ?? kTextBlackColor,
    fontSize: fontSize ?? 22,
  );
}

TextStyle kMediumBlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w500,
    color: color ?? kTextBlackColor,
  );
}

TextStyle kMedium1BlackTextStyle({
  Color? color,
  double? fontSize,
}) {
  return kDefaultTextStyle(
      fontWeight: FontWeight.w500,
      color: color ?? kTextBlackColor,
      fontSize: fontSize ?? 14);
}

TextStyle kMedium2BlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w500,
    color: color ?? kTextBlackColor,
  );
}

TextStyle kMedium3BlackTextStyle({
  Color? color,
  double? fontSize,
}) {
  return kDefaultTextStyle(
      fontWeight: FontWeight.w500,
      color: color ?? kTextBlackColor,
      fontSize: fontSize ?? 17);
}

TextStyle kSemiBold0BlackTextStyle({
  Color? color,
  double? fontSize,
}) {
  return kDefaultTextStyle(
      fontWeight: FontWeight.w600,
      color: color ?? kTextBlackColor,
      fontSize: fontSize ?? 17);
}

TextStyle kSemiBoldBlackTextStyle({
  Color? color,
  double? fontSize,
}) {
  return kDefaultTextStyle(
      fontWeight: FontWeight.w600,
      color: color ?? kTextBlackColor,
      fontSize: fontSize ?? 17);
}

TextStyle kSemiBold1BlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w600,
    color: color ?? kTextBlackColor,
  );
}

TextStyle kSemiBold2BlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w600,
    color: color ?? kTextBlackColor,
  );
}

TextStyle kSemiBold3BlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w600,
    color: color ?? kTextBlackColor,
  );
}

TextStyle kSemiBold4BlackTextStyle({Color color = kTextBlackColor}) {
  return kDefaultTextStyle(
      fontWeight: FontWeight.w600, color: color, fontSize: 16);
}

TextStyle kBold0BlackTextStyle({
  Color? color,
  double? fontSize,
}) {
  return kDefaultTextStyle(
      fontWeight: FontWeight.w700,
      color: color ?? kTextBlackColor,
      fontSize: fontSize ?? 24);
}

TextStyle kBoldBlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w700,
    color: color ?? kTextBlackColor,
  );
}

TextStyle kBold1BlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w700,
    color: color ?? kTextBlackColor,
    fontSize: 15
  );
}

TextStyle kBold2BlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w700,
    color: color ?? kTextBlackColor,
  );
}

TextStyle kBold3BlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w700,
    color: color ?? kTextBlackColor,
  );
}

TextStyle kBold4BlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w700,
    color: color ?? kTextBlackColor,
  );
}

TextStyle kExtra1BoldBlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w800,
    color: color ?? kTextBlackColor,
  );
}

TextStyle kExtraBold3BlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w800,
    color: color ?? kTextBlackColor,
  );
}

TextStyle kExtraBold4BlackTextStyle({Color? color}) {
  return kDefaultTextStyle(
    fontWeight: FontWeight.w800,
    color: color ?? kTextBlackColor,
  );
}

void kPrint(s) {
  log(s.toString());
}
