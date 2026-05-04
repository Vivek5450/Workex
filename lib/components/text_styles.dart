import 'package:flutter/material.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';

mixin AppTextStyles {
  static TextStyle ubuntuRegularTextStyle(
          {Color? color, FontWeight? fontWeight, double? fontSize,FontStyle? fontStyle}) =>
      TextStyle(
        color: color ?? kGreyColor5,
        fontSize: fontSize ?? 14,
        fontFamily: 'Sans',
        fontWeight: fontWeight ?? FontWeight.w500,
        height: 0,
        fontStyle: fontStyle ?? FontStyle.normal
      );
}
