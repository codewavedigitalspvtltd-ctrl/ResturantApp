import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foodapp/page/auth/boarding_page.dart';
import 'package:foodapp/page/home/custoemr/user_nav.dart';
import 'package:foodapp/page/home/resturant/resturant_nav.dart';
import 'package:foodapp/services/global.dart';
import 'package:get/get.dart';

import 'package:responsive_sizer/responsive_sizer.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () async {
      // check if user is available
      currentUser.id != ""
          ? currentUser.userType != 'restaurant'
              ? Get.offAll(const BottomNavUser())
              : Get.offAll(const BottomNavRes())
          : Get.off(const BoardingPage());

      // ✅ Fully registered user → go to UserDrawer
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/splash.png',
            height: 100.h,
            width: 100.w,
            fit: BoxFit.cover,
          ),
          // 'assets/images/img3.jpg'
        ),
      ],
    );
  }
}
