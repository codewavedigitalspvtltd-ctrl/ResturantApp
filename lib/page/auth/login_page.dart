import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/auth.dart';
import 'package:foodapp/page/auth/forgot_password.dart';
import 'package:foodapp/page/auth/signup_page.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final loginController = Get.put(AuthController());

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
              width: Get.width,
              fit: BoxFit.cover,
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
                    SizedBox(height: 20.h),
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
                              text_widget(
                                  "Welcome back!",
                                  fontSize: 21.sp,
                                  fontWeight: FontWeight.w700,
                                  isItalic: true),
                              const Spacer(),
                              // SizedBox(width: 3.w),
                              LanguageDropdown(bColors: MyColors.primary1),
                            ],
                          ),
                          SizedBox(height: 6.h),
                          textFieldWithPrefixSuffuxIconAndHintText(
                            'Enter your Email'.tr,
                            controller: loginController.emailController,
                            fillColor: Colors.white,
                            mainTxtColor: Colors.black,
                            radius: 12,
                            padd: 16,
                            bColor: const Color(0xffE6E6E6),
                            hintColor: const Color(0xff868686),
                            pColor: MyColors.primary1,
                          ),
                          SizedBox(height: 2.h),
                          textFieldWithPrefixSuffuxIconAndHintText(
                            'Password'.tr,
                            controller: loginController.passwordController,
                            fillColor: Colors.white,
                            obsecure: true,
                            isSuffix: true,
                            mainTxtColor: Colors.black,
                            radius: 12,
                            padd: 16,
                            bColor: const Color(0xffE6E6E6),
                            hintColor: const Color(0xff868686),
                            pColor: MyColors.primary1,
                          ),
                          SizedBox(height: 2.h),
                          Row(
                            children: [
                              const Spacer(),
                              onPress(
                                ontap: () {
                                  Get.to(const ForgotPassword());
                                },
                                child: text_widget(
                                  "Forgot Password?",
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600,
                                  color: MyColors.primary1,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6.h),
                          gradientButton(
                            "Sign In",
                            font: 15,
                            txtColor: MyColors.white,
                            ontap: () {
                              loginController.loginUser();
                            },
                            width: 90,
                            height: 5.6,
                            radius: BorderRadius.circular(16.0),
                            isColor: true,
                            isGrediant: false,
                            clr: MyColors.primary,
                          ),
                          SizedBox(height: 4.h),
                          Center(
                            child: text_widget(
                              "or continue with",
                              fontSize: 14.7.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: 2.4.h),
                          Row(
                            children: [
                              Expanded(
                                  child: InkWell(
                                onTap: () {
                                  loginController.gmailLogin(context);
                                },
                                child: Image.asset("assets/icons/gog.png",
                                    height: 6.h),
                              )),
                              Expanded(
                                  child: Image.asset("assets/icons/apple.png",
                                      height: 6.h)),
                              Expanded(
                                  child: Image.asset("assets/icons/fb.png",
                                      height: 6.h)),
                            ],
                          ),
                          SizedBox(height: 5.h),
                          Center(
                            child: onPress(
                              ontap: () {
                                Get.to(const SignupPage());
                              },
                              child: RichText(
                                text: TextSpan(
                                  text: 'Don’t have an account? ',
                                  style: GoogleFonts.plusJakartaSans(
                                      fontSize: 15,
                                      color: MyColors.black,
                                      fontWeight: FontWeight.w500),
                                  children: [
                                    TextSpan(
                                      text: 'Sign up now',
                                      style: GoogleFonts.plusJakartaSans(
                                          fontSize: 15,
                                          color: MyColors.primary1,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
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
