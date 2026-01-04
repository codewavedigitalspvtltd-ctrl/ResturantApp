import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/choose_user.dart';
import 'package:foodapp/page/auth/login_page.dart';
import 'package:foodapp/page/auth/signup_page.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class BoardingPage extends StatefulWidget {
  const BoardingPage({super.key});

  @override
  State<BoardingPage> createState() => _BoardingPageState();
}

class _BoardingPageState extends State<BoardingPage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            "assets/images/board.png",
            height: Get.height,
            width: Get.width,
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
          floatingActionButton: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              gradientButton(
                "Continue",
                font: 15,
                txtColor: MyColors.white,
                ontap: () {
                  Get.to(const ChooseUserType());
                },
                width: 90,
                height: 5.6,
                radius: BorderRadius.circular(16.0),
                isColor: true,
                isGrediant: false,
                clr: MyColors.primary,
              ),
              // SizedBox(height: 2.h),
              // onPress(
              //   ontap: () {
              //     Get.to(const SignupPage());
              //   },
              //   child: RichText(
              //     text: TextSpan(
              //       text: 'Don’t have an account? ',
              //       style: GoogleFonts.plusJakartaSans(
              //           fontSize: 15,
              //           color: MyColors.black,
              //           fontWeight: FontWeight.w500),
              //       children: [
              //         TextSpan(
              //           text: 'Sign up now',
              //           style: GoogleFonts.plusJakartaSans(
              //               fontSize: 15, color: MyColors.primary1),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ],
    );
  }
}
