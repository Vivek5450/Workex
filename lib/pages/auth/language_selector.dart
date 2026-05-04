import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/constant/image_constant.dart';

class LanguageSelector extends StatefulWidget {
  final bool isFromSplash;

  const LanguageSelector({super.key, this.isFromSplash = false});

  @override
  State<LanguageSelector> createState() => _LanguageSelectorState();
}

final UserPreferencesController userPreferencesController =
    Get.find<UserPreferencesController>();

class _LanguageSelectorState extends State<LanguageSelector> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            color: kBlueColor,
            child: Column(
              children: [
                Center(
                  child: Image.asset(
                    Assets.icAppLogoPink,
                    width: 130,
                    fit: BoxFit.cover,
                  ),
                ),
                SvgPicture.asset(
                  Assets.languageSelectorBanner,
                ),
              ],
            ),
          ),

          // White bottom container
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.6,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: FutureBuilder<Widget>(
                        future: languages(),
                        // Wrap the function with FutureBuilder
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                                child: CircularProgressIndicator());
                          } else if (snapshot.hasError) {
                            return Center(
                                child: Text('Error: ${snapshot.error}'));
                          } else {
                            return snapshot.data!;
                          }
                        },
                      ),
                    ),
                  ),
                  // Padding(
                  //   padding:  const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                  //   child: nextButton(SettingItem(key: userPreferencesController.isSelected.value)),
                  // ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 20),
                    child:
                        nextButton(userPreferencesController.isSelected.value),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Future<Widget> languages() async {
  //   final languagesList = await loadLanguageData();
  //
  //   return GridView.builder(
  //     itemCount: languagesList.length >= 2 ? 2 : languagesList.length,
  //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //       crossAxisCount: 3,
  //       crossAxisSpacing: 12,
  //       mainAxisSpacing: 12,
  //       childAspectRatio: 1,
  //     ),
  //     itemBuilder: (context, index) {
  //       return languageBox(languagesList[index]);
  //     },
  //   );
  // }

  Future<Widget> languages() async {
    final List<Map<String, dynamic>> languageData =
        await userPreferencesController.getRemoteConfigLanguageData();

    return GridView.builder(
      padding: const EdgeInsets.symmetric(vertical: 20),
      itemCount: languageData.length >= 2 ? 2 : languageData.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        final langItem = languageData[index];
        return languageBox(langItem);
      },
    );
  }

  // Widget languageBox(SettingItem languagesList) {
  //   return Obx(
  //         () {
  //       final isSelected =
  //           userPreferencesController.isSelected.value == languagesList.value ;
  //       return GestureDetector(
  //         onTap: () {
  //           userPreferencesController.selectLanguage(languagesList.value ?? '');
  //         },
  //         child: Container(
  //           alignment: Alignment.center,
  //           width: 90,
  //           height: 90,
  //           decoration: BoxDecoration(color: isSelected ? kBlueColor : const Color(0xFFF0F4FF)),
  //           child: Text(
  //             languagesList.value ?? '',
  //             style: TextStyle(
  //                 fontSize: isSelected ? 22 : 15,
  //                 color: isSelected ? kWhiteColor : kTextBlackColor),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  Widget languageBox(Map<String, dynamic> langItem) {
    final String value = langItem['value'] ?? '';
    final String imageUrl = langItem['image_url'] ?? '';

    return Obx(() {
      final isSelected = userPreferencesController.isSelected.value == value;
      return GestureDetector(
        onTap: () {
          userPreferencesController.selectLanguage(value);
        },
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? kBlueColor : const Color(0xFFF0F4FF),
            borderRadius: BorderRadius.circular(4),
            border:
                Border.all(color: isSelected ? kBlueColor : Colors.transparent),
          ),
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // if (imageUrl.isNotEmpty)
              //   Image.network(
              //     imageUrl,
              //     width: 40,
              //     height: 40,
              //     errorBuilder: (context, error, stackTrace) =>
              //         const Icon(Icons.language),
              //   ),
              // const SizedBox(height: 8),
              Text(
                value,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isSelected ? 16 : 14,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? kWhiteColor : kTextBlackColor,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  // Widget nextButton(SettingItem languagesList) {
  //   final isValid = (AppLocalizations.of(context)!.language == userPreferencesController.isSelected.value);
  //   return SizedBox(
  //     width: double.infinity,
  //     child: ElevatedButton(
  //       style: ElevatedButton.styleFrom(
  //         backgroundColor: kDoneButtonColor,
  //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
  //         padding: const EdgeInsets.symmetric(vertical: 14),
  //       ),
  //       onPressed: () {
  //         if(widget.isFromSplash){
  //           userPreferencesController.checkUserAlreadyLoggedIn();
  //         }else{
  //           Get.back(result: [languagesList]);
  //         }
  //       },
  //       child: Text(
  //         (isValid && (languagesList.value?.isNotEmpty ?? false)
  //             ? languagesList.value
  //             : AppLocalizations.of(context)!.label_next) ?? 'Next',
  //         style: const TextStyle(fontSize: 18, color: kWhiteColor),
  //       ),
  //     ),
  //   );
  // }
  Widget nextButton(String selectedLanguage) {
    final isValid =
        (AppLocalizations.of(context)!.language == selectedLanguage);
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: kDoneButtonColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        onPressed: () {
          if (widget.isFromSplash) {
            userPreferencesController.checkUserAlreadyLoggedIn();
          } else {
            Get.back(result: [selectedLanguage]);
          }
        },
        child: Text(
          (isValid && selectedLanguage.isNotEmpty
              ? selectedLanguage
              : AppLocalizations.of(context)!.label_next),
          style: const TextStyle(fontSize: 18, color: kWhiteColor),
        ),
      ),
    );
  }
}
