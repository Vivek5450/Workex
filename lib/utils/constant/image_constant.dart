import 'dart:developer';

import 'package:flutter/foundation.dart';

class Assets {
  static String assetImage = "assets/images/";
  static String assetIcon = "assets/Icons/";

  static String icBannerLogin = "${assetImage}banner_login.PNG";
  static String icAppLogoPink = "${assetImage}ic_app_logo_pink.PNG";
  static String icAppLogo = "${assetImage}ic_notification_logo.png";
  static String icPostedJobIcon = "${assetIcon}ic_my_posted_jobs.png";
  static String icCompanyProfileIconIcon = "${assetIcon}ic_profile_company.png";
  static String isCalendar = "${assetImage}calendar.png";
  static String isPerson = "${assetIcon}person.png";
  static String isCancelLeave = "${assetIcon}cancel_leave.png";
  static String isExitStaff = "${assetIcon}ic_exit_staff.png";
  static String isSuitCase = "${assetIcon}ic_suitcase.png";
  static String isSalaryProfile = "${assetIcon}ic_salary_profile.png";
  static String isErrorEmptyBox = "${assetIcon}ic_empty_inbox.svg";
  static String isMyPostedJobs = "${assetIcon}ic_my_posted_jobs.svg";
  static String isShift = "${assetIcon}ic_shift.svg";
  static String isNoInternet = "${assetImage}banner_no_internet.svg";
  static String languageSelectorBanner = "${assetIcon}ic_langauge_selection.svg";

}

void kPrint(s) {
  if (kDebugMode) {
    log(s.toString());
  }
}
