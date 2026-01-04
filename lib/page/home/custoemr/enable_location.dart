import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/custoemr/pick_location.dart';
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

class EnableLocation extends StatefulWidget {
  const EnableLocation({super.key});

  @override
  State<EnableLocation> createState() => _EnableLocationState();
}

class _EnableLocationState extends State<EnableLocation> {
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
       
         actions: [
          LanguageDropdown(bColors: MyColors.primary1),
          SizedBox(width: 3.w),
        ],

      
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 6.4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Spacer(),
                Center(child: Image.asset("assets/icons/lock.png",height: 22.h,)),
                Spacer(),
                Center(child: text_widget("Enable Location",
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                )),
                SizedBox(height: 1.h),
                Center(
                  child: text_widget("You’ll need to enable your location in order\nto use this app",
                  fontSize: 14.sp,
                  textAlign: TextAlign.center,
                  color: Color(0xff868686),
                  ),
                ),
                Spacer(),
gradientButton(
                                      "Use My Location",
                                      font: 15,
                                      txtColor: MyColors.white,
                                      ontap: () {
                                        Get.to(PickLocation());
                                
                                      },

                                      width: 90,
                                      height: 5.6,
                                      radius: BorderRadius.circular(16.0),
                                      isColor: true,
                                      isGrediant: false,
                                      clr: MyColors.primary,
                                    ),
                                    SizedBox(height: 2.h),
                                    gradientButton(
                                      "Skip",
                                      font: 15,
                                      txtColor: MyColors.primary,
                                      ontap: () {
                                        Get.to(PickLocation());
                                
                                      },

                                      width: 90,
                                      height: 5.6,
                                      radius: BorderRadius.circular(16.0),
                                      isColor: false,
                                      isGrediant: false,
                                      clr: MyColors.white,
                                    ),
                Spacer(),

                
              ],
         ),
        ),
      ),
    );
  }
}
