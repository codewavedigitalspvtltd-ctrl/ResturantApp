import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/choose_user.dart';
import 'package:foodapp/page/auth/login_page.dart';
import 'package:foodapp/page/auth/registration.dart/add_item.dart';
import 'package:foodapp/page/home/custoemr/contact_us.dart';
import 'package:foodapp/page/home/custoemr/policy_page.dart';
import 'package:foodapp/page/home/custoemr/user_change_password.dart';
import 'package:foodapp/page/home/custoemr/user_edit_profile.dart';
import 'package:foodapp/services/auth.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/account_deletion.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: gradientButton(
        "Logout",
        font: 15,
        txtColor: MyColors.white,
        ontap: () async {
          await Get.find<AuthServices>().logOut();

          Get.offAll(const ChooseUserType());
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
          "Profile",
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
              SizedBox(height: 1.5.h),
              Container(
                decoration: BoxDecoration(
                  color: MyColors.primary1,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(22.0),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          text_widget(
                            currentUser.name,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                          ),
                          SizedBox(height: 0.4.h),
                          text_widget(
                            currentUser.email,
                            color: Colors.white,
                            fontSize: 13.5.sp,
                          ),
                        ],
                      ),
                      const Spacer(),
                      onPress(
                          ontap: () {
                            Get.to(const EditProfileUser());
                          },
                          child: Image.asset(
                            "assets/icons/ep.png",
                            height: 4.5.h,
                          ))
                    ],
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              onPress(
                ontap: () {
                  Get.to(const UserChangePassword());
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 22.0, vertical: 18.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: const Color(0xffEFEFEF),
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Image.asset("assets/icons/p2.png", height: 2.6.h),
                      SizedBox(width: 4.w),
                      text_widget(
                        "Change Password",
                        color: Colors.black,
                        fontSize: 14.5.sp,
                        fontWeight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              Row(
                children: [
                  Expanded(
                      child: LanguageDropdown1(bColors: MyColors.primary1)),
                ],
              ),
              SizedBox(height: 2.h),
              onPress(
                ontap: () {
                  Get.to(const ContactUs());
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 22.0, vertical: 18.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: const Color(0xffEFEFEF),
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Image.asset("assets/icons/p4.png", height: 2.6.h),
                      SizedBox(width: 4.w),
                      text_widget(
                        "Contact Us",
                        color: Colors.black,
                        fontSize: 14.5.sp,
                        fontWeight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              onPress(
                ontap: () {
                  Get.to(const PrivacyPage());
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 22.0, vertical: 18.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: const Color(0xffEFEFEF),
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Image.asset("assets/icons/p5.png", height: 2.6.h),
                      SizedBox(width: 4.w),
                      text_widget(
                        "Privacy & Terms",
                        color: Colors.black,
                        fontSize: 14.5.sp,
                        fontWeight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              onPress(
                ontap: () {
                  showDeleteAccountDialog(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 22.0, vertical: 18.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: const Color(0xffEFEFEF),
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Remix.delete_bin_6_line,
                        color: Colors.red.shade700,
                        size: 2.6.h,
                      ),
                      SizedBox(width: 4.w),
                      text_widget(
                        "Delete Account",
                        color: Colors.red.shade700,
                        fontSize: 14.5.sp,
                        fontWeight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
