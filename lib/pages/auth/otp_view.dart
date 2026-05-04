import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/components/app_text_view.dart';
import 'package:workex_jobs_flutter/controller/auth_controller.dart';
import 'package:workex_jobs_flutter/pages/auth/login.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';
import 'package:workex_jobs_flutter/utils/loading_overlay.dart';
import 'package:workex_jobs_flutter/utils/theme/text_style.dart';

class OtpView extends StatefulWidget {
  final String mobileNumber;

  const OtpView({super.key, required this.mobileNumber});

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  final AuthController authController = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    authController.initOTPView();
  }

  @override
  void dispose() {
    super.dispose();
    authController.disposeTime();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => LoadingOverlay(
        showLoader: authController.showLoadingIndicator.value,
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () {
                Get.off(() => const LoginView());
              },
              icon: const Icon(Icons.arrow_back),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Obx(() => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppRegularTextView(
                      text: authController.labelEnterCode.value,
                      textColor: kTextBlackColor,
                      fontSize: 22,
                    ),
                    Row(
                      children: [
                        AppRegularTextView(
                          // text: AppLocalizations.of(context)!.label_sent_to(widget.mobileNumber),
                          text: authController
                              .formattedLabelSentTo(widget.mobileNumber),
                          textColor: kGreyColor6,
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        GestureDetector(
                            onTap: () {
                              Get.off(() => const LoginView());
                            },
                            child: AppRegularTextView(
                              text: authController.labelEdit.value,
                              textColor: kBlueColor,
                            )),
                      ],
                    ),
                    OtpTextField(
                      numberOfFields: 6,
                      enabledBorderColor: kTextBlackColor,
                      borderColor: kTextBlackColor,
                      focusedBorderColor: kTextBlackColor,
                      showFieldAsBox: false,
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      onSubmit: (code) {
                        authController.otpCode.value = code;
                        authController.verifyOTP(
                          context: context,
                          mobileNo: widget.mobileNumber,
                        );
                      },
                      onCodeChanged: (code) {
                        authController.otpCode.value = code;
                      },
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        // Left-side: "Didn't get a code" view
                        Obx(
                          () => authController.canResend.value
                              ? GestureDetector(
                                  onTap: () {
                                    authController.resendOtp(
                                      mobileNo: widget.mobileNumber,
                                      context: context,
                                    );
                                  },
                                  child: Text(
                                    authController.labelDidNotGetCode.value,
                                    style: kNormal0BlackTextStyle(
                                        color: kBlueColor),
                                  ),
                                )
                              : const SizedBox(), // Placeholder for when "canResend" is false
                        ),

                        // Right-side: Remaining time view
                        Obx(
                          () => authController.canResend.value
                              ? const SizedBox() // Placeholder for when "canResend" is true
                              : Padding(
                                  padding: const EdgeInsets.only(right: 12),
                                  child: Text(
                                    '00:${authController.remainingTime.value.toString().padLeft(2, '0')}',
                                    style: kNormal0BlackTextStyle(),
                                  ),
                                ),
                        ),

                        /*Obx(
                      () => authController.canResend.value
                          ? Align(
                            child: Container(
                                padding: const EdgeInsets.all(8.0),
                                child: GestureDetector(
                                  onTap: () {
                                    authController.resendOtp(
                                      mobileNo: widget.mobileNumber,
                                      context: context,
                                    );
                                  },
                                  child: Text(
                                    AppConstant.didntGetCodeText,
                                    style:
                                        kNormal0BlackTextStyle(color: kBlueColor),
                                  ),
                                ),
                              ),
                          )
                          : Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: Text(
                                '00:${authController.remainingTime.value.toString().padLeft(2, '0')}',
                                style: kNormal0BlackTextStyle(),
                              ),
                            ),
                    ),*/
                      ],
                    ),
                  ],
                )),
          ),
          bottomNavigationBar: Obx(
            () => GestureDetector(
              onTap: () {
                if (authController.otpCode.value.length == 6) {
                  authController.verifyOTP(
                    context: context,
                    mobileNo: widget.mobileNumber,
                  );
                }
              },
              child: Container(
                height: 50,
                width: MediaQuery.of(context).size.width,
                color: authController.otpCode.value.length == 6
                    ? kGreenColor
                    : kGreyColor4,
                child: Center(
                    child: AppRegularTextView(
                  text: authController.buttonVerify.value,
                  textColor: kWhiteColor,
                )),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
