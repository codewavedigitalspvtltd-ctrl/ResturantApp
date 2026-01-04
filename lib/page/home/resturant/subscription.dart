import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/resturant/edit_profile_res.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../widgets/txt_field.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,

        elevation: 0,
        leadingWidth: 14.w,
         leading: Padding(
            padding:  EdgeInsets.only(left:17.0),
            child: onPress(
              ontap: (){
                Get.back();
              },
              child: Image.asset("assets/icons/back.png",height: 6.h,)),
          ),
        title: text_widget(
          "Subscription",
             fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,

        actions: [
          LanguageDropdown(bColors: MyColors.primary1),
          SizedBox(width: 3.w),
        ],
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 6.4.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                  // height: 55.h,
                  // width: 88.w,
                  decoration: BoxDecoration(
                    color: MyColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text_widget(
                        'Monthly Plan',
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        textAlign: TextAlign.start,
                        color: Color(0xffFFFFFF),
                      ),
                      SizedBox(height: 0.5.h),
                      text_widget(
                        'Lorem Ipsum is simply',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w300,
                        textAlign: TextAlign.start,
                        color: Color(0xffFFFFFF),
                      ),
                      SizedBox(height: 2.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          text_widget(
                            '\$15',
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                            textAlign: TextAlign.start,
                            color: Color(0xffFFFFFF),
                          ),
                          text_widget(
                            '/month',
                            fontSize: 16.sp,
                            height: 2.0,
                            fontWeight: FontWeight.w300,
                            textAlign: TextAlign.start,
                            color: Color(0xffFFFFFF),
                          ),
                        ],
                      ),
                      SizedBox(height: 2.h),

                      Divider(color: Color.fromARGB(96, 255, 255, 255)),
                      SizedBox(height: 1.h),
                      SizedBox(height: 1.h),

                      FeatureList1(),
                      SizedBox(height: 4.h),
                      Align(
                        alignment: Alignment.center,
                        child: onPress(
                          ontap: () {
                            // Get.to(AllEmployees(isBuy: true));
                          },
                          child: Container(
                              height: 4.5.h,
                            width: 60.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Color(0xffFFFFFF),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: text_widget(
                              'Choose Plan',
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              textAlign: TextAlign.center,
                              color: Color(0xffCC8640),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 1.h),
                    ],
                  ),
                ),
                SizedBox(height: 2.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
                  // height: 55.h,
                  // width: 88.w,
                  decoration: BoxDecoration(
                    color: MyColors.primary1,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text_widget(
                        'Monthly Plan',
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        textAlign: TextAlign.start,
                        color: Color(0xffFFFFFF),
                      ),
                      SizedBox(height: 0.5.h),
                      text_widget(
                        'Lorem Ipsum is simply',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w300,
                        textAlign: TextAlign.start,
                        color: Color(0xffFFFFFF),
                      ),
                      SizedBox(height: 2.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          text_widget(
                            '\$15',
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                            textAlign: TextAlign.start,
                            color: Color(0xffFFFFFF),
                          ),
                          text_widget(
                            '/month',
                            fontSize: 16.sp,
                            height: 2.0,
                            fontWeight: FontWeight.w300,
                            textAlign: TextAlign.start,
                            color: Color(0xffFFFFFF),
                          ),
                        ],
                      ),
                      SizedBox(height: 2.h),

                      Divider(color: Color.fromARGB(96, 255, 255, 255)),
                      SizedBox(height: 1.h),
                      SizedBox(height: 1.h),

                      FeatureList1(),
                      SizedBox(height: 4.h),
                      Align(
                        alignment: Alignment.center,
                        child: onPress(
                          ontap: () {
                            // Get.to(AllEmployees(isBuy: true));
                          },
                          child: Container(
                            height: 4.5.h,
                            width: 60.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Color(0xffFFFFFF),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: text_widget(
                              'Choose Plan',
                              fontSize: 14.sp,
                              
                              fontWeight: FontWeight.w500,
                              textAlign: TextAlign.center,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 1.h),
                    ],
                  ),
                ),
                      SizedBox(height: 4.h),

            
              ],
            ),
          ),
        ),
      ),
    );
  }
}
