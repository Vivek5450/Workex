import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/auth_controller.dart';
import 'package:workex_jobs_flutter/model/remote_config_model.dart';
import 'package:workex_jobs_flutter/pages/auth/language_selector.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/constant/image_constant.dart';
import 'package:workex_jobs_flutter/utils/custom_button.dart';
import 'package:workex_jobs_flutter/utils/loading_overlay.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final AuthController authController = Get.put(AuthController());

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    authController.scrollController.dispose();
    authController.mobileFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isKeyboardVisible = MediaQuery.of(context).viewInsets.bottom > 0;
    final langs = authController.selectedLanguages.value;
    final isValid = (AppLocalizations.of(context)!.language ==
        userPreferencesController.isSelected.value);
    return Obx(
      () => LoadingOverlay(
        showLoader: authController.showLoadingIndicator.value,
        child: Scaffold(
          backgroundColor: kWhiteColor,
          resizeToAvoidBottomInset: true,
          // Ensures keyboard pushes content up
          appBar: AppBar(
            backgroundColor: kWhiteColor,
            elevation: 0,
            scrolledUnderElevation: 2,
            automaticallyImplyLeading: false,
            title: _buildAppBarView(),
            actions: [
              GestureDetector(
                  onTap: () async {
                    final result = await Get.to(() => const LanguageSelector());
                    if (result != null && result is List<SettingItem>) {
                      // You now have access to languagesList
                      authController.selectedLanguages.value = result;
                    }
                  },
                  child: Row(
                    children: [
                      const Icon(Icons.language),
                      Column(
                        children: [
                          const Text('Language'),
                          Text(AppLocalizations.of(context)!.language),
                        ],
                      )
                    ],
                  )),
              const SizedBox(
                width: 10,
              )
            ],
          ),
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Column(
                  children: [
                    _buildHeaderTextView(),
                    Expanded(
                      child: SingleChildScrollView(
                        controller: authController.scrollController,
                        child: IntrinsicHeight(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child: AnimatedContainer(
                                  curve: Curves.easeInOut,
                                  height: isKeyboardVisible
                                      ? MediaQuery.of(context).size.height /
                                          3.5 // Smaller when keyboard open
                                      : MediaQuery.of(context).size.height /
                                          1.9,
                                  duration: const Duration(seconds: 0),
                                  child: Image.asset(
                                    Assets.icBannerLogin,
                                    fit: BoxFit.contain,
                                    //height: MediaQuery.of(context).size.height / 2.5,
                                  ),
                                ),
                              ),
                              Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: Obx(() => _buildTextField()),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Obx(() => authController
                                      .showLoadingIndicator.value
                                  ? const Center(
                                      child: CircularProgressIndicator())
                                  : CustomButton(
                                      title: authController.loginLabel.value,
                                      onPressed: () =>
                                          authController.validateInput(context),
                                    )),
                              Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: _buildPrivacyPolicyText(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppBarView() {
    return Container(
      height: 150,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.only(left: 4),
      child: Image.asset(
        Assets.icAppLogoPink,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildHeaderTextView() {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Obx(
          () => AppRegularTextView(
            text: authController.welcomeTitle.value,
            allowEllipsis: false,
            fontSize: 25,
            textColor: kLoginTitleColor,
            fontWeight: FontWeight.bold,
          ),
        ));
  }

  Widget _buildTextField() {
    return TextFormField(
      style: const TextStyle(
          fontWeight: FontWeight.bold, color: kTextBlackColor, fontSize: 18),
      controller: authController.mobileNoController.value,
      keyboardType: TextInputType.phone,
      maxLength: 10,
      onChanged: (value) {
        if (value.length == 10) {
          FocusScope.of(context).unfocus(); // Dismiss the keyboard
        }
      },
      focusNode: authController.mobileFocusNode,
      onTap: () {
        /// Instantly jump without animation
        Future.delayed(const Duration(milliseconds: 300), () {
          const extraScroll = 300.0;
          final max = authController.scrollController.position.maxScrollExtent +
              extraScroll;
          authController.scrollController.jumpTo(
            max.clamp(
              0.0,
              authController.scrollController.position.maxScrollExtent,
            ),
          );
        });
      },
      decoration: InputDecoration(
          filled: true,
          fillColor: kGreyColor3,
          counterText: '',
          prefixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: AppRegularTextView(
                    text: authController.countryCode.value,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    textColor: kTextBlackColor,
                  )),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                height: 30,
                width: 1.5,
                color: kBlueColor,
              ),
            ],
          ),
          hintText: authController.hintMobileInput.value,
          hintStyle: TextStyle(color: kBlueGreyColor6),
          border: const OutlineInputBorder(),
          focusedBorder: const OutlineInputBorder()),
    );
  }

  Widget _buildPrivacyPolicyText() {
    return Obx(() {
      final String rawText = authController.termsPolicyText.value;

      if (rawText.isEmpty) {
        return const SizedBox(); // or a placeholder like CircularProgressIndicator
      }

      final String linkText =
          (userPreferencesController.selectedLocale.value.languageCode == 'en')
              ? 'Terms of Privacy Policy'
              : 'गोपनीयता नीति';

      final int start = rawText.indexOf(linkText);
      final int end = start + linkText.length;

      if (start == -1) {
        return Text(rawText); // Fallback if no match
      }

      return RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: rawText.substring(0, start),
              style: const TextStyle(color: Colors.black),
            ),
            TextSpan(
              text: linkText,
              style: const TextStyle(color: Colors.blue),
              recognizer: TapGestureRecognizer()
                ..onTap = () async {
                  final Uri url =
                      Uri.parse('https://panel.workex.jobs/policy/');
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url, mode: LaunchMode.externalApplication);
                  } else {
                    throw 'Could not launch $url';
                  }
                },
            ),
            TextSpan(
              text: rawText.substring(end),
              style: const TextStyle(color: Colors.black),
            ),
          ],
        ),
      );
    });
  }
}
