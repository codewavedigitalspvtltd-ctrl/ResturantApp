import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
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
                              text_widget("Reset Password!",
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
                            'New Password'.tr,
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
                          SizedBox(height: 10.h),
                          gradientButton(
                            "Save",
                            font: 15,
                            txtColor: MyColors.white,
                            ontap: () {},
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
