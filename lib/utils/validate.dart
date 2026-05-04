import 'package:workex_jobs_flutter/utils/constant/app_constant.dart';

class Validator {
  String? validateMobile(String? value) {
    String? patttern = r'(^(?:[+0]9)?[0-9]{10,12}$)';
    RegExp regExp = RegExp(patttern);
    if (value != null) {
      if (value.isEmpty) {
        return AppConstant.pleaseEnterMobileText;
      } else if (!regExp.hasMatch(value)) {
        return AppConstant.pleaseEnterValidMobileText;
      }
    }
    return null;
  }
}
