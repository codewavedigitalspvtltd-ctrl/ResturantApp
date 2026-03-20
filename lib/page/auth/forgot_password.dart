import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/reset_password.dart';
import 'package:foodapp/page/auth/signup_page.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/lbg.png",
              height: Get.height,
              fit: BoxFit.cover,
              width: Get.width,
            ),
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 18.h),
                    // Center(
                    //   child:
                    //       Image.asset("assets/images/logo.png", height: 12.h),
                    // ),
                    SizedBox(height: 7.h),
                    Expanded(
                        child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              text_widget("Forgot Password",
                                  fontSize: 21.sp,
                                  fontWeight: FontWeight.w700,
                                  isItalic: true),
                              const Spacer(),
                              // SizedBox(width: 3.w),
                              LanguageDropdown(bColors: MyColors.primary1),
                            ],
                          ),
                          SizedBox(height: 1.h),
                          text_widget(
                            "Enter your email address where we send reset\npassword link",
                            fontSize: 14.4.sp,
                            color: const Color(0xffA3A3A3),
                          ),
                          SizedBox(height: 6.h),
                          textFieldWithPrefixSuffuxIconAndHintText(
                            'Enter your Email'.tr,
                            fillColor: Colors.white,
                            mainTxtColor: Colors.black,
                            radius: 12,
                            padd: 16,
                            bColor: const Color(0xffE6E6E6),
                            hintColor: const Color(0xff868686),
                            pColor: MyColors.primary1,
                          ),
                          SizedBox(height: 10.h),
                          gradientButton(
                            "Send",
                            font: 15,
                            txtColor: MyColors.white,
                            ontap: () async {
                              final email = emailController.text.trim();

                              if (email.isEmpty || !email.contains('@')) {
                                EasyLoading.showInfo(
                                    "Please enter a valid email");
                                return;
                              }

                              try {
                                EasyLoading.show(
                                    status: "Sending reset link...");
                                await FirebaseAuth.instance
                                    .sendPasswordResetEmail(email: email);
                                EasyLoading.dismiss();
                                EasyLoading.showSuccess(
                                    "Password reset email sent!");
                                Navigator.pop(context);
                              } catch (e) {
                                EasyLoading.dismiss();
                                EasyLoading.showInfo(
                                    "Failed to send email. Check email or try again.");
                                print("Password reset error: $e");
                              }
                            },
                            width: 90,
                            height: 5.6,
                            radius: BorderRadius.circular(16.0),
                            isColor: true,
                            isGrediant: false,
                            clr: MyColors.primary,
                          ),
                          SizedBox(height: 4.h),
                          SizedBox(height: 5.h),
                        ],
                      ),
                    ))
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
