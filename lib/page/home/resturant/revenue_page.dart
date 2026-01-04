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

class RevenuePage extends StatefulWidget {
  const RevenuePage({super.key});

  @override
  State<RevenuePage> createState() => _RevenuePageState();
}

class _RevenuePageState extends State<RevenuePage> {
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
          "Revenue",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,

      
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
          SizedBox(height: 1.5.h),
          Row(
            children: [
              Expanded(child: Container(
                decoration: BoxDecoration(
                  color: MyColors.primary,
                  borderRadius: BorderRadius.circular(14)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(22.0),
                  child: Column(
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text_widget("\$ 21.5k",
                      fontSize: 18.9.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                      ),
                      SizedBox(height: 1.8.h),
                      text_widget('36 Orders Paid\nOnline',
                      color: Colors.white,
                      fontSize: 14.sp,
                      textAlign: TextAlign.center,
                      ),
                      
                    ],
                  ),
                ),
              )),
              SizedBox(width: 3.w),
               Expanded(child: Container(
                decoration: BoxDecoration(
                  color: MyColors.primary1,
                  borderRadius: BorderRadius.circular(14)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(22.0),
                  child: Column(
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text_widget("\$ 15k",
                      fontSize: 18.9.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white
                      ),
                      SizedBox(height: 1.8.h),
                      text_widget('(36) Orders Paid\nThrough Cash',
                      color: Colors.white,
                      fontSize: 14.sp,
                      textAlign: TextAlign.center,
                      ),
                      
                    ],
                  ),
                ),
              )),

            ],
          ),
          SizedBox(height: 3.5.h),
          Container(
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  text_widget("Amount In Wallet",
                  color: Colors.white,
                  fontSize: 15.sp,
                  ),
                  Spacer(),
                    text_widget("\$ 60000",
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 4.h),
           ...List.generate(4, (index){
                                      return    Padding(
                                        padding:  EdgeInsets.only(bottom:2.h),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(16),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey.withOpacity(0.1),
                                                spreadRadius: 2,
                                                blurRadius: 7,
                                                offset: const Offset(0, 3), // changes position of shadow 
                                              ),  
                                            ],
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(14.0),
                                            child: Row(
                                              children: [
                                                Image.asset("assets/icons/salad.png",height: 10.h,),
                                                SizedBox(width: 3.w),
                                                Expanded(child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        text_widget("#23908324",
                                                        fontSize: 15.6.sp,
                                                        fontWeight: FontWeight.w600,
                                                        ),
                                                        Spacer(),
                                                           text_widget("\$10.35",
                                                        fontSize: 16.sp,
                                                        fontWeight: FontWeight.w600,
                                                        color: MyColors.primary1,
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(height: 1.2.h),
                                                    Row(
                                                      children: [
                                                        Image.asset("assets/icons/dp.png",height: 2.h,),
                                                        SizedBox(width: 0.8.w),
                                                        text_widget("john Deo",
                                                        fontSize: 13.sp,
                                                        fontWeight: FontWeight.w600,
                                                        color: Color(0xff929090),
                                                        ),
                                                        Spacer(),
                                                  
                                                      ],
                                                    ),
                                                   SizedBox(height: 1.2.h),
                                                    Row(
                                                      children: [
                                                       
                                                        text_widget("30 June 2025",
                                                        fontSize: 13.7.sp,
                                                        fontWeight: FontWeight.w600,
                                                        color: Color(0xff929090),
                                                        ),
                                                        Spacer(),
                                                         Image.asset(
                                                  "assets/icons/online.png",
                                                  height: 2.4.h,
                                                     ),
                                                       
                                                      ],
                                                    ),
                                                  ],
                                                ))
                                              ],
                                            ),
                                          ),
                                         ),
                                      );
                                    })
        ],
            ),
          ),
        ),
      ),
    );
  }
}
