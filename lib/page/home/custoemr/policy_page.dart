import 'package:flutter/material.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';

import 'package:responsive_sizer/responsive_sizer.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          "assets/icons/policy.png"
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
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
              "Privacy Policy",
              fontSize: 19.6.sp,
              fontWeight: FontWeight.w600,
            ),
            centerTitle: true,
          ),
        
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                text_widget(
                  'A dwarf who brings a standard along with ',
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xffFFB823),
                ),
                SizedBox(height: 2.h),
                text_widget(
                  'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy .Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy .Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy .',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.start,
                  color: Color(0xff696969),
                ),
            
                SizedBox(height: 2.h),
                text_widget(
                  'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy .Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy .Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy .',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.start,
                  color: Color(0xff696969),
                ),
                SizedBox(height: 1.h),
                text_widget(
                  'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy .Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy.',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.start,
                  color: Color(0xff696969),
                ),
                SizedBox(height: 1.h),
                text_widget(
                  'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy.',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.start,
                  color: Color(0xff696969),
                ),
                SizedBox(height: 1.h),
                text_widget(
                  'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy .Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy.',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.start,
                  color: Color(0xff696969),
                ),
                SizedBox(height: 1.h),
                text_widget(
                  'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy.',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.start,
                  color: Color(0xff696969),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
