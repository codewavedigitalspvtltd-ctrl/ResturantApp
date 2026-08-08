import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/choose_user.dart';
import 'package:foodapp/page/home/custoemr/all_reviews.dart';
import 'package:foodapp/page/home/custoemr/contact_us.dart';
import 'package:foodapp/page/home/custoemr/policy_page.dart';
import 'package:foodapp/page/home/custoemr/user_change_password.dart';
import 'package:foodapp/page/home/resturant/edit_profile_res.dart';
import 'package:foodapp/page/home/resturant/revenue_page.dart';
import 'package:foodapp/services/auth.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/account_deletion.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ProfilePageRes extends StatefulWidget {
  const ProfilePageRes({super.key});

  @override
  State<ProfilePageRes> createState() => _ProfilePageResState();
}

class _ProfilePageResState extends State<ProfilePageRes> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
            child: Image.asset("assets/icons/back.png", height: 6.h),
          ),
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
              Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: currentUser.coverImg != ""
                        ? FancyShimmerImage(
                            imageUrl: currentUser.coverImg,
                            height: 16.h,
                            width: Get.width,
                            boxFit: BoxFit.cover,
                          )
                        : Image.asset(
                            "assets/icons/food.png",
                            height: 16.h,
                            width: Get.width,
                            fit: BoxFit.cover,
                          ),
                  ),
                  Positioned.fill(
                    bottom: -4.h,
                    child: Align(
                        alignment: Alignment.bottomCenter,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: FancyShimmerImage(
                            imageUrl: currentUser.profileImg,
                            height: 8.h,
                            width: 8.h,
                            boxFit: BoxFit.cover,
                          ),
                        )),
                  ),
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment.topRight,
                      child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                        stream: FirebaseFirestore.instance
                            .collection('reviews')
                            .where('restaurantId', isEqualTo: currentUser.id)
                            .snapshots(),
                        builder: (context, snapshot) {
                          final docs = snapshot.data?.docs ?? [];
                          final ratings = docs
                              .map((doc) => ((doc.data()['rating'] ?? 0) as num)
                                  .toDouble())
                              .toList();
                          final average = ratings.isEmpty
                              ? 0.0
                              : ratings.reduce((a, b) => a + b) /
                                  ratings.length;
                          final countText =
                              docs.isEmpty ? '(0)' : '(${docs.length})';

                          return Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Remix.star_fill,
                                      color: const Color(0xffFFC529),
                                      size: 1.6.h,
                                    ),
                                    SizedBox(width: 1.w),
                                    text_widget(
                                      average.toStringAsFixed(1),
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12.6.sp,
                                    ),
                                    SizedBox(width: 1.w),
                                    text_widget(
                                      countText,
                                      color: const Color(0xff929090),
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12.4.sp,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6.h),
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
                          Get.to(const EditProfileRes());
                        },
                        child: Image.asset(
                          "assets/icons/ep.png",
                          height: 4.5.h,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              onPress(
                ontap: () {
                  Get.to(const RevenuePage());
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22.0,
                    vertical: 18.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xffEFEFEF)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Image.asset("assets/icons/p1.png", height: 2.6.h),
                      SizedBox(width: 4.w),
                      text_widget(
                        "Revenue",
                        color: Colors.black,
                        fontSize: 14.5.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              onPress(
                ontap: () {
                  Get.to(
                    () => ReviewsPage(
                      restaurantId: currentUser.id,
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22.0,
                    vertical: 18.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xffEFEFEF)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Remix.star_smile_fill,
                        color: MyColors.primary1,
                        size: 2.6.h,
                      ),
                      SizedBox(width: 4.w),
                      text_widget(
                        "Reviews",
                        color: Colors.black,
                        fontSize: 14.5.sp,
                        fontWeight: FontWeight.w500,
                      ),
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
                    horizontal: 22.0,
                    vertical: 18.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xffEFEFEF)),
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
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              Row(
                children: [
                  Expanded(
                    child: LanguageDropdown1(bColors: MyColors.primary1),
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              onPress(
                ontap: () {
                  Get.to(const ContactUs());
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22.0,
                    vertical: 18.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xffEFEFEF)),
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
                      ),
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
                    horizontal: 22.0,
                    vertical: 18.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xffEFEFEF)),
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
                      ),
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
                    horizontal: 22.0,
                    vertical: 18.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xffEFEFEF)),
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
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 6.h),
              gradientButton(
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
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
