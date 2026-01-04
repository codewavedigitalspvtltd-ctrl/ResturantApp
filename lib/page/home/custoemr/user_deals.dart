import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/registration.dart/add_deal.dart';
import 'package:foodapp/page/auth/registration.dart/add_item.dart';
import 'package:foodapp/page/home/custoemr/user_fodd_Detail.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class UserAllDeals extends StatefulWidget {
  const UserAllDeals({super.key});

  @override
  State<UserAllDeals> createState() => _UserAllDealsState();
}

class _UserAllDealsState extends State<UserAllDeals> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: gradientButton(
        "Add New Deal",
        font: 15,
        txtColor: MyColors.white,
        ontap: () {
          Get.to(const AddDeal());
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
          "Deals For You",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 1.5.h),
              ...List.generate(2, (index) {
                return onPress(
                  ontap: () {
                    // Get.to( UserFoodDetailView());
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 18.0),
                    child: Container(
                      //  width: 75.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(19),
                        color: const Color(0xffFD2929),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            "assets/images/pizza.png",
                          ),
                          SizedBox(height: 0.4.h),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12.0, vertical: 12),
                            child: Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    text_widget(
                                      "Deal Name Here",
                                      fontSize: 17.5.sp,
                                      color: MyColors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    SizedBox(height: 0.9.h),
                                    text_widget(
                                      "Chicken, Cheese and pineapple",
                                      fontSize: 14.sp,
                                      color: MyColors.white,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    text_widget(
                                      "\$10.35",
                                      fontSize: 17.5.sp,
                                      color: MyColors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    SizedBox(height: 0.9.h),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/icons/res1.png",
                                          height: 2.h,
                                        ),
                                        SizedBox(width: 0.8.w),
                                        text_widget(
                                          "Burger King",
                                          fontSize: 13.sp,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              SizedBox(height: 4.h),
            ],
          ),
        ),
      ),
    );
  }
}
