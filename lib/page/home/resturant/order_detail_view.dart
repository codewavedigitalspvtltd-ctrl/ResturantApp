import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../widgets/txt_field.dart';
class OrderDetailView extends StatefulWidget {
  final bool isReview; // 👈 optional parameter

  const OrderDetailView({
    super.key,
    this.isReview = false, // 👈 default is false (optional)
  });

  @override
  State<OrderDetailView> createState() => _OrderDetailViewState();
}

class _OrderDetailViewState extends State<OrderDetailView> {
int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
    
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
          title: text_widget("Order Details",
            fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
          ),
          centerTitle: true,
       
        
        ),
     
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal:22.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
         children: [
          SizedBox(height: 2.h),
          Image.asset("assets/icons/food1.png",),
          SizedBox(height: 3.h),
          text_widget("Food Name Here",
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          ),
          SizedBox(height: 1.3.h),
           Row(
                                                      children: [
                                                        Image.asset("assets/icons/time.png",height: 2.h,),
                                                        SizedBox(width:1.4.w),
                                                        text_widget("10-15 mins",
                                                        fontSize: 14.sp,
                                                        fontWeight: FontWeight.w600,
                                                        color: Color(0xff929090),
                                                        ),
                                                        Spacer(),
                                                        text_widget("Order 30 min ago",
                                                        fontSize: 14.sp,
                                                        fontWeight: FontWeight.w600,
                                                        color: Color(0xff929090),
                                                        ),
                                                      ],
                                                    ),
          SizedBox(height: 3.h),
          Row(
            // 
            children: [
             Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                 text_widget("\$",
              height: 2.2,
              fontSize: 15.sp,
              color: MyColors.primary1,
              fontWeight: FontWeight.w600,
              ),
              text_widget("9.50",
               fontSize: 23.sp,
              color: MyColors.primary1,
              fontWeight: FontWeight.bold,
              ),
              ],
             ),
              Spacer(),
              text_widget("Quantity:02",
              fontSize: 16.3.sp,
              ),
            ],
          ),
          SizedBox(height: 2.5.h),
          text_widget("Brown the beef better. Lean ground beef – I like to use 85% lean angus. Garlic – use fresh  chopped. Spices – chili powder, cumin, onion powder.",
          fontSize: 15.sp,
          color: Color(0xff858992),
          ),
          SizedBox(height: 2.5.h),
          text_widget("Choice of Add On",
          fontWeight: FontWeight.bold,
          fontSize: 17.sp,
          ),
              SizedBox(height: 2.h),
                Row(
                  children: [
                    Image.asset("assets/icons/f3.png",height: 5.6.h),
                    SizedBox(width: 3.w),
                    text_widget("Masroom",
                    fontSize: 15.sp,
                    ),
                    Spacer(),
                    text_widget("+\$2.30",
                    fontSize: 15.sp,
                    ),
                    SizedBox(width: 2.w),
                    Image.asset("assets/icons/radio.png",height: 2.6.h,),
                  ],
                ),
                  SizedBox(height: 2.h),
                  Container(
                    width: Get.width,
                    decoration: BoxDecoration(
                      color: Color(0xffF6F6F6),
                      borderRadius: BorderRadius.circular(12),

                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          text_widget("Note:",
                          fontSize: 15.sp,
                          ),
                          SizedBox(height: 0.5.h),
                          text_widget("Brown the beef better. Lean ground beef – I like to use 85% lean angus.",
                          fontSize: 14.sp,
                          color: Color(0xff858992),
                          ),
                       ],
                      ),
                    ),
                  ),
                  SizedBox(height: 3.h),
                  widget.isReview?Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color(0xffEEEEEE),
                      )
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset("assets/icons/user.png",height: 6.h,),
                              SizedBox(width: 3.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  text_widget("Your Review",
                                  fontSize: 14.7.sp,
                                  fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(height: 0.4.h),
                                  Image.asset("assets/icons/star.png",height: 1.4.h,),
                                ],
                              )
                            ],
                          ),
                          SizedBox(height: 1.4.h),
                          text_widget("Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not ",
                          fontSize: 12.6.sp,
                          fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                    ),
                  ):SizedBox(),
                  SizedBox(height: 10.h,)

         ],
          ),
          ),
        ),
      ),
    );
  }
}