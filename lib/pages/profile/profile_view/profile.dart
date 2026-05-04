import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/controller/profile_controller.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/components/alert_box.dart';
import 'package:workex_jobs_flutter/model/dashboard/staff_basic_detail_response_model.dart';
import 'package:workex_jobs_flutter/pages/auth/language_selector.dart';
import 'package:workex_jobs_flutter/pages/current_employment_detail/current_employment_detail.dart';
import 'package:workex_jobs_flutter/pages/profile/profile_view/edit_profile.dart';
import 'package:workex_jobs_flutter/pages/profile/profile_view/profile_picture.dart';
import 'package:workex_jobs_flutter/pages/profile/settings/document_locker/document_locker.dart';
import 'package:workex_jobs_flutter/pages/profile/settings/help/help_page.dart';
import 'package:workex_jobs_flutter/pages/salary/salary_history.dart';
import 'package:workex_jobs_flutter/pages/selfie_view/selfie_register_view.dart';
import 'package:workex_jobs_flutter/remote_config/get_data_method.dart';
import 'package:workex_jobs_flutter/utils/app_localization_helper.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/constant/app_constant.dart';
import 'package:workex_jobs_flutter/utils/constant/image_constant.dart';
import 'package:workex_jobs_flutter/utils/date_time_utils.dart';
import 'package:workex_jobs_flutter/utils/utils.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final UserPreferencesController userPreferences =
      Get.put(UserPreferencesController());
  final DashboardController dashboardController =
      Get.find<DashboardController>();
  final ProfileController profileController = Get.put(ProfileController());

  @override
  void initState() {
    super.initState();
    userPreferences.getUserDetails();
    profileController.fetchGeolocation();

    profileController.getRemoteConfigProfileData();
    profileController.getRemoteConfigLanguageData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      appBar: AppBar(
        centerTitle: false,
        title: Obx(() => Text(profileController.profileTitle.value)),
        backgroundColor: kWhiteColor,
        elevation: 3,
        leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: const Icon(Icons.arrow_back)),
      ),
      body: Obx(
        () => SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                Center(child: _circleAvatar()),
                const SizedBox(height: 20),
                _personalInformation(),
                ListView.builder(
                  padding: const EdgeInsets.all(0),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: dashboardController.employeeData.length,
                  itemBuilder: (context, index) {
                    var employee = dashboardController.employeeData[index];
                    return employmentCard(employee);
                  },
                ),
                profileController.arrGeoFencingLocation.isNotEmpty
                    ? _location()
                    : const SizedBox.shrink(),
                const SizedBox(
                  height: 5,
                ),
                AppRegularTextView(
                  text: profileController.settingsTitle.value,
                  textColor: kTextBlackColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  // since it's inside a scroll view
                  itemCount: profileController.settingsItems.length,
                  itemBuilder: (context, index) {
                    final item = profileController.settingsItems[index];
                    final key = item['key'];
                    final title = item['title'] ?? '';
                    final desc = item['desc'] ?? '';
                    final imageUrl = item['image_url'];
                    return Column(
                      children: [
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: (imageUrl != null && imageUrl.isNotEmpty)
                              ? Image.network(
                                  imageUrl,
                                  width: 30,
                                  height: 30,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(Icons.broken_image),
                                )
                              : const Icon(Icons.image_not_supported),
                          title: Text(
                              profileController.getTitleFromKey(key) ?? ''),
                          subtitle: Text(profileController.getTitleFromKey(key,
                                  isDescription: true) ??
                              ''),
                          trailing: key == 'LANGUAGE'
                              ? SizedBox(
                                  width: 120,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      AppRegularTextView(
                                        text: userPreferences.isSelected.value,
                                        fontSize: 16,
                                        textColor: kTextBlackColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      const Icon(
                                        Icons.arrow_drop_down_sharp,
                                        size: 30,
                                      ),
                                    ],
                                  ),
                                )
                              : const Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 13,
                                  weight: 700,
                                ),
                          onTap: () {
                            switch (key) {
                              case 'DOCUMENT':
                                Get.to(() => const DocumentLocker());
                                break;
                              case 'SELFIE':
                                Get.to(() => const SelfieRegisterView());
                                break;
                              case 'LANGUAGE':
                                showLanguageBottomSheet(
                                    context, profileController);
                                break;
                              case 'LOGOUT':
                                showLogoutDialog(context, userPreferences);
                                break;
                              // Add more cases as needed
                            }
                          },
                        ),
                        const Divider(),
                      ],
                    );
                  },
                ),

                // _settingsSection(
                //     icon: Icons.document_scanner_outlined,
                //     title: 'Document Locker',
                //     subtitle: 'Upload and Manage your documents securely here',
                //     onTap: () {
                //       Get.to(const DocumentLocker());
                //     }),
                // dashboardController.isPhotoAttendanceConfig.value
                //     ? _settingsSection(
                //         icon: Icons.camera_alt_rounded,
                //         title: profileController.selfieTitle.value,
                //         subtitle:profileController.selfieDesc.value,
                //         onTap: () => Get.to(() => const SelfieRegisterView()),
                //       )
                //     : const SizedBox.shrink(),
                // _settingsSection(
                //   icon: Icons.money_outlined,
                //   title: 'Salary',
                //   subtitle: 'Check salary history and salary structure here',
                //   onTap: () => Get.to(() => const SalaryHistory()),
                // ),
                //_settingsLanguage(),
                // _settingsSection(
                //     icon: Icons.help_outline,
                //     title: 'Help',
                //     onTap: () => Get.to(HelpPage()),
                //     subtitle: 'Frequently Asked Questions,Contact Us'),
                // _settingsSection(
                //   icon: Icons.exit_to_app_sharp,
                //   title: profileController.titleLogout.value,
                //   onTap: () => showLogoutDialog(context, userPreferences),
                // ),
                Center(child: Text(userPreferences.version.value))
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _circleAvatar() {
    return Obx(() => Stack(
          children: [
            GestureDetector(
              onTap: () {
                Get.to(() => const ProfilePicture());
              },
              child: CircleAvatar(
                radius: 50,
                backgroundImage: userPreferences.userProfilePic.value.isNotEmpty
                    ? NetworkImage(userPreferences.userProfilePic.value)
                    : null,
              ),
            ),
            Positioned(
              bottom: 1,
              right: 5,
              child: GestureDetector(
                onTap: () {
                  Get.to(() => const EditProfile());
                },
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: kGreyColor2,
                  ),
                  child: const Icon(Icons.edit, color: kBlueColor, size: 20),
                ),
              ),
            ),
          ],
        ));
  }

  Widget _personalInformation() {
    return Obx(
      () => Column(
        children: [
          Row(
            children: [
              Text(profileController.personalInfoTitle.value,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              const Spacer(),
              // IconButton(
              //   onPressed: () {
              //     Get.to(() => const EditProfile());
              //   },
              //   icon: const Icon(Icons.edit),
              //   iconSize: 18,
              // ),
            ],
          ),
          const SizedBox(height: 10),
          _profileField(Icons.person, profileController.getHintName(),
              userPreferences.userName.value),
          const SizedBox(height: 10),
          _profileField(Icons.call, profileController.getHintMobile(),
              userPreferences.userMobileNumber.value),
          const SizedBox(height: 10),
          const Divider(thickness: 10, color: kOffWhiteColor),
        ],
      ),
    );
  }

  Widget _profileField(
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppRegularTextView(
                  text: label, fontSize: 14, fontWeight: FontWeight.w500),
              Text(value, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _location() {
    return Obx(() {
      final locations = profileController.arrGeoFencingLocation;

      if (profileController.showLoadingIndicator.value) {
        return const Center(child: CircularProgressIndicator());
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Geofencing Locations',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Text('You can mark your location from this location'),
          const SizedBox(
            height: 20,
          ),
          ListView.builder(
              itemCount: profileController.arrGeoFencingLocation.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              // Let parent scroll if needed
              itemBuilder: (context, index) {
                final location = locations[index];
                final address = location.restrictedLocation?.address;
                final displayAddress =
                    location.restrictedLocation?.formattedAddress ??
                        'Address not available';
                return ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 20,
                        color: kBlueGreyColor5,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        location.restrictedLocation?.name ?? 'Unknown',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'View on map',
                              style: TextStyle(
                                  fontSize: 13,
                                  color: kBlueColor,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(width: 2),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 13,
                              color: kBlueColor,
                              weight: 700,
                            ),
                          ],
                        ),
                        onTap: () async {
                          double latitude =
                              location.restrictedLocation?.latitude ?? 0.0;
                          double longitude =
                              location.restrictedLocation?.longitude ?? 0.0;

                          final Uri googleMapUrl = Uri.parse(
                            'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
                          );

                          if (await canLaunchUrl(googleMapUrl)) {
                            await launchUrl(googleMapUrl,
                                mode: LaunchMode.externalApplication);
                          } else {
                            throw 'Could not launch Google Maps';
                          }
                        },
                      ),
                    ],
                  ),
                  subtitle: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 30.0, top: 5),
                          child: Text(
                            displayAddress,
                            textAlign: TextAlign.justify,
                            style: TextStyle(fontSize: 14, color: kGreyColor5),
                          ),
                        ),
                      ),
                      const Expanded(child: SizedBox()),
                    ],
                  ),
                );
              }),
          const Divider(thickness: 10, color: kOffWhiteColor),
        ],
      );
    });
  }

  Widget _settingsSection(
      {required IconData icon,
      required String title,
      String? subtitle,
      required VoidCallback onTap}) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(icon),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: subtitle != null ? Text(subtitle) : null,
          trailing: const Icon(Icons.arrow_forward_ios_outlined, size: 15),
          onTap: onTap,
        ),
        const Divider(),
      ],
    );
  }

  Widget _settingsLanguage() {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.language),
          title: Text(
            profileController.languageTitle.value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            profileController.languageDesc.value,
            softWrap: false,
            overflow: TextOverflow.visible,
          ),
          trailing: SizedBox(
            width: 120,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                AppRegularTextView(
                  text: userPreferences.isSelected.value,
                  fontSize: 16,
                  textColor: kTextBlackColor,
                  fontWeight: FontWeight.bold,
                ),
                const Icon(
                  Icons.arrow_drop_down_sharp,
                  size: 30,
                ),
              ],
            ),
          ),
          onTap: () {
            //showLanguageBottomSheet(context,profileController);
          },
        ),
        const Divider(),
      ],
    );
  }

  // void showLanguageBottomSheet(BuildContext context) async {
  //   userPreferences.isLoading.value = true; // Show loader
  //
  //   final languagesList = await loadLanguageData();
  //   userPreferences.isLoading.value = false; // Hide loader when done
  //
  //   showModalBottomSheet(
  //     isDismissible: true,
  //     context: context,
  //     isScrollControlled: true,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
  //     ),
  //     builder: (BuildContext context) {
  //       return SizedBox(
  //         width: double.infinity,
  //         height: 600,
  //         child: Obx(() {
  //           if (userPreferences.isLoading.value) {
  //             return const Center(
  //               child: CircularProgressIndicator(),
  //             );
  //           }
  //
  //           final selectedLang = userPreferences.tempSelectedLanguage.value.isNotEmpty
  //               ? userPreferences.tempSelectedLanguage.value
  //               : userPreferences.isSelected.value;
  //
  //           return Obx(
  //             ()=> Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Padding(
  //                   padding: const EdgeInsets.only(left: 40, right: 40, top: 20),
  //                   child: Text(
  //                    profileController.preferredLanguageTitle.value,
  //                     style: TextStyle(
  //                       fontSize: 18,
  //                       fontWeight: FontWeight.bold,
  //                       color: Colors.black.withOpacity(0.8),
  //                     ),
  //                   ),
  //                 ),
  //                 Padding(
  //                   padding: const EdgeInsets.symmetric(horizontal: 40),
  //                   child: Text(
  //                     profileController.totalLanguageTitle.value,
  //                     style: TextStyle(
  //                       fontSize: 12,
  //                       fontWeight: FontWeight.bold,
  //                       color: Colors.black.withOpacity(0.8),
  //                     ),
  //                   ),
  //                 ),
  //                 const SizedBox(height: 10),
  //                 Expanded(
  //                   child: ListView.separated(
  //                     itemCount: languagesList.length >= 2 ? 2 : languagesList.length,
  //                     separatorBuilder: (_, __) => const Divider(indent: 60),
  //                     itemBuilder: (context, index) {
  //                       final lang = languagesList[index];
  //                       final isSelected = lang.value == selectedLang;
  //                       return ListTile(
  //                         leading: Image.network(
  //                           lang.imageUrl ?? '',
  //                           width: 40,
  //                           height: 40,
  //                           errorBuilder: (context, error, stackTrace) =>
  //                           const Icon(Icons.language),
  //                         ),
  //                         title: Text(lang.value ?? ''),
  //                         subtitle: Text(lang.defaultValue ?? ''),
  //                         trailing: isSelected
  //                             ? Container(
  //                           width: 24,
  //                           height: 24,
  //                           decoration: const BoxDecoration(
  //                             shape: BoxShape.circle,
  //                             color: kTextBlackColor,
  //                           ),
  //                           child: const Icon(
  //                             Icons.check,
  //                             size: 16,
  //                             color: Colors.white,
  //                           ),
  //                         )
  //                             : Icon(
  //                           Icons.circle_outlined,
  //                           size: 30,
  //                           color: kGreyColor4,
  //                         ),
  //                         onTap: () {
  //                           userPreferences.tempSelectedLanguage.value = lang.value ?? '';
  //                           print("Temporarily selected: ${lang.value} (${lang.key})");
  //                         },
  //                       );
  //                     },
  //                   ),
  //                 ),
  //                 setLanguageButton()
  //               ],
  //             ),
  //           );
  //         }),
  //       );
  //     },
  //   );
  // }

  void showLanguageBottomSheet(
      BuildContext context, ProfileController controller) async {
    final languagesList = await controller.getRemoteConfigLanguageData();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return SizedBox(
          width: double.infinity,
          height: 600,
          child: Obx(() {
            final selectedLang =
                userPreferences.tempSelectedLanguage.value.isNotEmpty
                    ? userPreferences.tempSelectedLanguage.value
                    : userPreferences.isSelected.value;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 40, right: 40, top: 20),
                  child: Text(
                    profileController.preferredLanguageTitle.value,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black.withOpacity(0.8),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    profileController.totalLanguageTitle.value,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.black.withOpacity(0.8),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView.separated(
                    itemCount:
                        languagesList.length >= 2 ? 2 : languagesList.length,
                    separatorBuilder: (_, __) => const Divider(indent: 60),
                    itemBuilder: (context, index) {
                      final lang = languagesList[index];
                      final String key = lang['key'] ?? '';
                      final String value = lang['value'] ?? '';
                      final String defaultValue = lang['default_value'] ?? '';
                      final String imageUrl = lang['image_url'] ?? '';
                      final isSelected = lang['value'] == selectedLang;
                      return ListTile(
                        leading: Image.network(
                          imageUrl,
                          width: 40,
                          height: 40,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.language),
                        ),
                        title: Text(defaultValue),
                        subtitle: Text(value),
                        trailing: isSelected
                            ? Container(
                                width: 24,
                                height: 24,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: kTextBlackColor,
                                ),
                                child: const Icon(
                                  Icons.check,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              )
                            : Icon(
                                Icons.circle_outlined,
                                size: 30,
                                color: kGreyColor4,
                              ),
                        onTap: () {
                          print("Selected: $defaultValue ($key)");
                          userPreferences.tempSelectedLanguage.value =
                              value ?? '';
                        },
                      );
                    },
                  ),
                ),
                setLanguageButton(),
              ],
            );
          }),
        );
      },
    );
  }

  Widget setLanguageButton() {
    return Container(
      color: kDoneButtonColor,
      width: double.infinity,
      child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: kDoneButtonColor),
          onPressed: () {
            final selected = userPreferences.tempSelectedLanguage.value;
            if (selected.isNotEmpty) {
              userPreferences
                  .selectLanguage(selected); // Apply selected language
            }
            Get.back();
          },
          child: Obx(
            () => AppRegularTextView(
              text: profileController.setButtonLabel.value,
              textColor: kWhiteColor,
              fontWeight: FontWeight.bold,
              fontSize: 15,
              textAlign: TextAlign.center,
            ),
          )),
    );
  }

  Widget employmentCard(Data employee) {
    return GestureDetector(
      onTap: () => Get.to(() => CurrentEmploymentDetail(employee: employee)),
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          const SizedBox(
            height: 5,
          ),
          Obx(
            () => Row(
              children: [
                AppRegularTextView(
                  text: profileController.currentEmploymentTitle.value,
                  textColor: kTextBlackColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ],
            ),
          ),
          Row(
            children: [
              Image.asset(
                Assets.icCompanyProfileIconIcon,
                height: 35,
                width: 20,
              ),
              const SizedBox(
                width: 10,
              ),
              AppRegularTextView(
                text: '${employee.basicDetails!.company!.popularName}',
                textColor: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              const Spacer(),
              Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: employee.basicDetails!.status == 'ACTIVE'
                      ? employmentActiveButton(employee)
                      : const SizedBox.shrink())
            ],
          ),
          employeeDetails(employee),
          const Divider(thickness: 10, color: kOffWhiteColor),
        ],
      ),
    );
  }

  Widget employeeDetails(Data employee) {
    return Padding(
      padding: const EdgeInsets.only(left: 30),
      child: Obx(
        () => Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppRegularTextView(
                        text: profileController.legalNameTitle.value,
                        fontSize: 12),
                    Text('${employee.basicDetails!.name}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ))
                  ],
                ),
                const SizedBox(
                  width: 10,
                ),
                IconButton(
                  onPressed: () {
                    Get.bottomSheet(
                      legalNameBottomSheet(),
                      isScrollControlled: true,
                    );
                  },
                  icon: const Icon(
                    Icons.info_outline,
                    size: 18,
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 15,
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppRegularTextView(
                        text: profileController.hintMonthlySalary.value,
                        fontSize: 12),
                    Text('₹ ${employee.payrollConfig!.salary}',
                        style: const TextStyle(
                          fontSize: 16,
                          color: kTextBlackColor,
                          fontWeight: FontWeight.w500,
                        ))
                  ],
                ),
                const SizedBox(
                  width: 100,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppRegularTextView(
                        text: profileController.joiningDateTitle.value,
                        fontSize: 12),
                    Text(
                      DateTimeUtils().getFormattedDate(
                          inputDate: employee.basicDetails!.joiningDate,
                          pattern: 'd MMM,yyyy'),
                      style: const TextStyle(
                        fontSize: 15,
                        color: kTextBlackColor,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ],
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget legalNameBottomSheet() {
    return Container(
      width: double.infinity,
      height: 120,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text:
                          '${LocalizationService.strings.name_as_employment}: ',
                      style: const TextStyle(
                          color: Color(0xFF373656),
                          fontSize: 13,
                          fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text: LocalizationService.strings.name_as_employment_desc,
                      style: const TextStyle(
                          color: Color(0xFFA8B5BA),
                          fontSize: 13,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  Widget employmentActiveButton(Data employee) {
    return Container(
      decoration: BoxDecoration(
          color: kGreenColor, borderRadius: BorderRadius.circular(6)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
        child: AppRegularTextView(
          text: '${employee.basicDetails!.status}',
          textColor: kWhiteColor,
          fontSize: 12,
        ),
      ),
    );
  }
}
