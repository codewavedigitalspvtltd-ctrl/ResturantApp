import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/auth.dart';
import 'package:foodapp/page/auth/login_page.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(
        init: AuthController(),
        builder: (AuthController controller) => GestureDetector(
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
                            //   child: Image.asset("assets/images/logo.png",
                            //       height: 12.h),
                            // ),
                            SizedBox(height: 7.h),
                            Expanded(
                                child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    children: [
                                      text_widget("Register here!",
                                          fontSize: 21.sp,
                                          fontWeight: FontWeight.w700,
                                          isItalic: true),
                                      const Spacer(),
                                      // SizedBox(width: 3.w),
                                      LanguageDropdown(
                                          bColors: MyColors.primary1),
                                    ],
                                  ),
                                  SizedBox(height: 6.h),
                                  controller.localImage == null
                                      ? InkWell(
                                          onTap: () async {
                                            controller.file =
                                                await controller.getFile(
                                                    'Select Profile Image'.tr,
                                                    2);
                                            if (controller.file != null) {
                                              controller.localImage =
                                                  controller.file!.path;
                                              controller.update();
                                            }
                                          },
                                          child: CircleAvatar(
                                            backgroundColor: MyColors.primary
                                                .withOpacity(0.1),
                                            radius: 6.h,
                                            child: Icon(
                                              Icons.camera_alt,
                                              color: MyColors.primary,
                                            ),
                                          ),
                                        )
                                      : InkWell(
                                          onTap: () async {
                                            controller.file =
                                                await controller.getFile(
                                                    'Select Profile Image'.tr,
                                                    2);
                                            if (controller.file != null) {
                                              controller.localImage =
                                                  controller.file!.path;
                                              controller.update();
                                            }
                                          },
                                          child: CircleAvatar(
                                            backgroundColor:
                                                Colors.white.withOpacity(0.1),
                                            radius: 6.h,
                                            backgroundImage:
                                                Image.file(controller.file!)
                                                    .image,
                                          ),
                                        ),
                                  SizedBox(height: 2.h),
                                  textFieldWithPrefixSuffuxIconAndHintText(
                                    'Full Name'.tr,
                                    fillColor: Colors.white,
                                    mainTxtColor: Colors.black,
                                    radius: 12,
                                    controller: controller.nameController,
                                    padd: 16,
                                    bColor: const Color(0xffE6E6E6),
                                    hintColor: const Color(0xff868686),
                                    pColor: MyColors.primary1,
                                  ),
                                  SizedBox(height: 2.h),
                                  textFieldWithPrefixSuffuxIconAndHintText(
                                    'Enter Email'.tr,
                                    controller: controller.emailController,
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
                                    'Enter Phone Number'.tr,
                                    controller: controller.phoneController,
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
                                    controller: controller.passwordController,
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
                                  textFieldWithPrefixSuffuxIconAndHintText(
                                    'Confirm Password'.tr,
                                    controller:
                                        controller.confirmPasswordController,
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
                                  SizedBox(height: 6.h),
                                  gradientButton(
                                    "Sign Up",
                                    font: 15,
                                    txtColor: MyColors.white,
                                    ontap: () {
                                      currentUser.userType = userType == 0
                                          ? "customer"
                                          : "restaurant";
                                      print("userType ${currentUser.userType}");
                                      controller.signUp();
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
                                          controller.gmailLogin(context);
                                        },
                                        child: Image.asset(
                                            "assets/icons/gog.png",
                                            height: 6.h),
                                      )),
                                      Expanded(
                                          child: Image.asset(
                                              "assets/icons/apple.png",
                                              height: 6.h)),
                                      Expanded(
                                          child: Image.asset(
                                              "assets/icons/fb.png",
                                              height: 6.h)),
                                    ],
                                  ),
                                  SizedBox(height: 5.h),
                                  Center(
                                    child: onPress(
                                      ontap: () {
                                        Get.to(const LoginPage());
                                      },
                                      child: RichText(
                                        text: TextSpan(
                                          text: 'Already have an account? ',
                                          style: GoogleFonts.plusJakartaSans(
                                              fontSize: 15,
                                              color: MyColors.black,
                                              fontWeight: FontWeight.w500),
                                          children: [
                                            TextSpan(
                                              text: 'Sign in now',
                                              style:
                                                  GoogleFonts.plusJakartaSans(
                                                      fontSize: 15,
                                                      color: MyColors.primary1,
                                                      fontWeight:
                                                          FontWeight.w600),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 5.h),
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
            ));
  }
}
