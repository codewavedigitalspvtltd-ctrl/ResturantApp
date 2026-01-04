import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/registration.dart/add_item.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class UserChangePassword extends StatefulWidget {
  const UserChangePassword({super.key});

  @override
  State<UserChangePassword> createState() => _UserChangePasswordState();
}

class _UserChangePasswordState extends State<UserChangePassword> {
  TextEditingController emailController = TextEditingController();

  @override
  void initState() {
    emailController.text = currentUser.email;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: gradientButton(
        "Send",
        font: 15,
        txtColor: MyColors.white,
        ontap: () async {
          final email = emailController.text.trim();

          if (email.isEmpty || !email.contains('@')) {
            EasyLoading.showInfo("Please enter a valid email");
            return;
          }

          try {
            EasyLoading.show(status: "Sending reset link...");
            await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
            EasyLoading.dismiss();
            EasyLoading.showSuccess("Password reset email sent!");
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
      appBar: AppBar(
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 14.w,
        leading: Padding(
          padding: const EdgeInsets.only(left: 17.0),
          child: onPress(
              ontap: () {
                Get.back();
              },
              child: Image.asset(
                "assets/icons/back.png",
                height: 6.h,
              )),
        ),
        title: text_widget(
          "Change Password",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 5.h),
              text_widget(
                "Please enter your email to receive reset password link.",
                fontSize: 16.sp,
                color: Colors.grey,
                textAlign: TextAlign.start,
              ),
              SizedBox(height: 3.2.h),
              textFieldWithPrefixSuffuxIconAndHintText(
                'Enter Email'.tr,
                controller: emailController,
                fillColor: Colors.white,
                isSuffix: false,
                mainTxtColor: Colors.black,
                radius: 12,
                padd: 16,
                bColor: const Color(0xffE6E6E6),
                hintColor: const Color(0xff868686),
                pColor: MyColors.primary1,
              ),
              SizedBox(height: 2.h),
            ],
          ),
        ),
      ),
    );
  }
}

class FeatureList1 extends StatelessWidget {
  final List<Map<String, String>> features = [
    {
      "icon": "",
      "text": "Lorem Ipsum is simply",
    },
    {
      "icon": "",
      "text": "Lorem Ipsum is simply",
    },
    {
      "icon": "",
      "text": "Lorem Ipsum is simply",
    },
  ];

  FeatureList1({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: features.map((feature) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Row(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 0.3.h,
                backgroundColor: Colors.white,
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Text(
                  feature['text']!,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
