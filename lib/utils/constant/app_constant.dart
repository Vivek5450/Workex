class AppConstant {
  static String loadingText = "Loading...";
  static String loginText = "Login";
  static String pleaseEnterMobileText = 'Please enter valid mobile number';
  static String validationNoCanNotEmptyText = 'Phone number cannot be empty';
  static String phoneNoNumericText = 'Phone number must be numeric';
  static String validPhoneNOText =
      'Phone number must be between 3 and 10 digits';
  static String loginHeaderText = 'Welcome to the World of Work & Workers';
  static String pleaseEnterValidMobileText =
      "please enter valid mobile number..";

  static String privacyPolicyText =
      'By providing your number, you agree to receive all the job notifications and update via WhatsApp and SMS and also agree to our ';
  static String termsOfPrivacyLinkText = 'Terms of Privacy Policy';
  static String otpVerificationText = 'Enter your verification code';
  static String otpSentToText = 'Sent to';
  static String editText = 'Edit';
  static String verifyText = 'VERIFY';
  static String clockInText = 'Clock In';
  static String clockOutText = 'Clock Out';
  static String didntGetCodeText = "Didn't get a code?";
  static String clockOutAlertText = "Are you sure want to Clock-Out?";
  static String noText = "No";
  static String yesText = "Yes";

  static String restrictedLocationText =
      'Your attendance requires the manager’s approval as you’re not within your attendance location!';

  static String legalName =
      'This is the name by which employer manages your attendance & payslip details, if you find it incorrect please ask them to update!  ';

  //status code
  static const int success = 200;
  static const int badRequest = 400;
  static const int unauthorized = 401;
  static const int serverError = 500;
  static const int faceListTimer = 20;
  static const int currentTimeTimer = 10;
  static bool isRegisterClockIn = false;

//Vernacular Helper getDataFromFile
  static const String moduleName = "app_content";
  static const String version = "v2";

  //File name
  static const String leaveContent = "leave_content";
  static const String appContent = "app_content";
  static const String staffHomecontent = "staff_home_content";
  static const String staffContent = "staff_content";
  static const String quizRewardsContent = "quiz_rewards_content";
  static const String exitContent = "exit_content";

  //vernacular helper key
  static const String vernacularListLeaveApplyNote = "array_leave_apply_note";
  static const String vernacularMyLeave = "my_leave";
  static const String vernacularApplyLeave = "apply_leave";
  static const String vernacularLeaveDuration = "array_leave_slot";
  static const String vernacularModuleProfileLoading = "profile_loading";
  static const String vernacularModuleHome = "home";
  static const String vernacularModuleMenuStaff = "array_list";
  static const String vernacularModuleStaffProfile = "staff_profile";
  static const String vernacularModuleCommonData = "common_data";
  static const String vernacularModuleChangeLanguage = "change_language";
  static const String vernacularModuleCurrentEmployment = "current_employment";
  static const String vernacularModuleApplyResignation = "apply_resignation";
  static const String vernacularModuleArrayStaffResignation =
      "array_staff_resignation_works";
  static const String vernacularModuleStaffResignation = "staff_resignation";
  static const String vernacularModuleOnBoarding = "onboarding";
  static const String vernacularModuleLeaveDetail = "leave_detail";
  static const String vernacularModuleCandidateProfileEdit =
      "candidate_profile_and_edit";
  static const String vernacularModuleAddExitDetails =
      "add_exit_details_fragment";
}
