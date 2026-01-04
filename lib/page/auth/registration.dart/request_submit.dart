import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/registration.dart/profile_setup.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
class RequestSubmit extends StatefulWidget {
  const RequestSubmit({super.key});

  @override
  State<RequestSubmit> createState() => _RequestSubmitState();
}

class _RequestSubmitState extends State<RequestSubmit> {
  @override
  void initState() {
    super.initState();
     Timer(const Duration(seconds: 2), () async {
      // check if user is available
     
      // ✅ Fully registered user → go to UserDrawer
      Get.offAll(() => const ProfileSetup());
    });
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal:22.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Spacer(),
                   LanguageDropdown(bColors: MyColors.primary1),
                ],
              ),
              SizedBox(height: 8.h),
              Center(
                child: text_widget("Request Send",
                fontSize: 19.sp,
                fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 1.2.h),
              Center(
                child: SizedBox(
                  width: 78.w,
                  child: text_widget("Request send to the admin for creation of account. Wait until admin approve the request.",
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff868686),
                  textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              Center(
                child: Image.asset("assets/icons/req.png",
                width: Get.width,
                fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}