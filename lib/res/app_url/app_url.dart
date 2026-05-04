class AppUrl {


  static const String baseUrl = 'https://magneto.workex.dev/api/';
  static const String hrmsBaseUrl = 'https://bhokal.workex.dev/api/';

  //v2 Instance URL
  static const String sendOTPURL = 'auth/send-otp';
  static const String validateOTPURL = 'auth/workex/validate-otp';
  static const String addFCM = 'fcm';
  static const String uploadSingleSelfie = 'upload/single_file';

  //hrms URL
  static const String getLastLoginRole =
      'v1/users/user_boot/get_last_login_role/';
  static const String hrmsLogin =
      'v1/users/user_boot/login_business_role_selected/';
  static const String getStaffHomePageSummary =
      'v1/employee/sme_employee/get_staff_home_page_summary/';
  static const String getStaffBasicDetails = 'v2/employee/staff/get_basic_details/';
  static const String getUserRoles = 'v1/users/user_boot/list_user_roles_using_marketplace_token/?page=1&page_size=50';
  static const String getAttendanceReport = 'v1/attendance/attendance_report/get_my_attendance_sme/';
  static const String getActiveAttendanceShift = 'v2/attendance/attendance_ledger/get_active_attendance_shift/';
  static const String getOverTimeList = 'v1/sme_payroll/over_time/overtime_list/';
  static const String getFaceLists = 'v2/attendance/faces/list_faces/';
  static const String getLateFineLists = 'v1/sme_payroll/late_fine/late_fine_list';
  static const String switchUserRole = 'v1/users/user_boot/switch_user_token_by_marketplace_token/';
  static const String markAttendance = 'v2/attendance/attendance_ledger/';
  static const String logout = 'v1/users/user_boot/user_logout/';
  static const String leaveListing = 'v2/attendance/leave_request/get_leave_request/';
  static const String leaveConfig = 'v2/attendance/leave_config/get_leave_configs/';
  static const String applyLeave = 'v2/attendance/leave_request/leave_raise_request/';
  static const String cancelLeave = 'v2/attendance/leave_request/';
  static const String adjustClockInTime = 'v1/attendance/regularisation/raise_regularisation_request/';
  static const String regularisedAttendanceDetail = 'v1/attendance/regularisation/list_regularisation_request_employee/';
  static const String registerFace = 'v2/attendance/faces/';
  static const String deleteFace = 'v2/attendance/faces/';
  static const String applyResignation = 'v1/offboarding/employee/request_offboard/';
  static const String requestResignationDetail = 'v1/offboarding/employee/';
  static const String geofencingLocation= 'v2/attendance/restricted_address/list_of_restricted_location_assigned_to_user_staff/';
  static const String salaryHistory= 'v1/payroll/employee_payout_structure/get_list_of_revised_salary_for_self/';
  static const String salaryHistoryDetails= 'v1/payroll/employee_payout_structure/get_breakup_for_given_structure/';
  static const String shiftList= 'v2/attendance/employee_shift/';
  static const String editProfileData= 'v1/employee/sme_employee/update_employee_details/';
  static const String checkForUserRoleStaff= 'v1/users/user_boot/check_for_user_role_status_v2/';
  static const String acceptStaffInvitation = 'v1/employee/sme_employee/';

  static const String documentLocker= 'v1/users/marketplace_user_attribute/fetch_all_attributes_for_user/';
  static const String documentLockerSave = 'v1/users/marketplace_user_attribute/bulk_update_attribute/';




  static const String refreshURL = 'auth/refresh';
  static const String hrmsRefreshURL = 'v1/users/user_boot/hr_token_refresh/';





}
