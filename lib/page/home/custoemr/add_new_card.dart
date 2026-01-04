

import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:roundcheckbox/roundcheckbox.dart';

class AddNewCard extends StatefulWidget {
  const AddNewCard({super.key});

  @override
  State<AddNewCard> createState() => _AddNewCardState();
}

class _AddNewCardState extends State<AddNewCard> {
  String? selectedStatus;
  String? selectedAssignee;
  String? selectedAssignee1;
  String? selectedAssignee2;


  String? selectedSorting;
  DateTime? selectedDate;

  final Color primaryColor = const Color(0xffcf8b3d);
  final Color dropdownBgColor = const Color(0xfff6f6f6);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar:  AppBar( foregroundColor: Colors.white,
        surfaceTintColor: Colors.white,
  
      leading: Padding(
            padding:  EdgeInsets.only(left:17.0),
            child: onPress(
              ontap: (){
                Get.back();
              },
              child: Image.asset("assets/icons/back.png",height: 6.h,)),
          ),
        
        title:  Text(
          'Add New Card',
          style: GoogleFonts.plusJakartaSans(
              fontWeight: FontWeight.bold, color: Colors.black,  fontSize: 18.6.sp,),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             
           
            Image.asset("assets/images/card1.png"),
              SizedBox(height: 4.h),
              text_widget("Card Name",
                                    color: Colors.black,
                                   fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    ),
                                    SizedBox(height: 0.8.h),
                                    textFieldWithPrefixSuffuxIconAndHintText(
                                              "Write Here".tr,
                                              isEmail: true,
                              
                                              fillColor: Color(0xffF8F8F8),
                                              mainTxtColor: Colors.black,
                                              radius: 12,
                                              padd: 16,
                                              //bColor: MyColors.primary2,
                                              hintColor: Colors.black54,
                                                bColor: Colors.transparent,
                                             
                                              pColor: MyColors.primary1,
                                            ),
                                             SizedBox(height: 2.h),
                                              text_widget("Card Number",
                                    color: Colors.black,
                                   fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    ),
                                    SizedBox(height: 0.8.h),
                                    textFieldWithPrefixSuffuxIconAndHintText(
                                              "Write Here".tr,
                                              isEmail: true,
                              
                                              fillColor: Color(0xffF8F8F8),
                                              mainTxtColor: Colors.black,
                                              radius: 12,
                                              padd: 16,
                                              //bColor: MyColors.primary2,
                                              hintColor: Colors.black54,
                                                bColor: Colors.transparent,
                                             
                                              pColor: MyColors.primary1,
                                            ),
                                             SizedBox(height: 2.h),
                                             Row(
                                              children: [
                                                Expanded(child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                     text_widget("Expiry  Date",
                                    color: Colors.black,
                                   fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    ),
                                    SizedBox(height: 0.8.h),
                                    textFieldWithPrefixSuffuxIconAndHintText(
                                              "Write Here".tr,
                                              isEmail: true,
                              
                                              fillColor: Color(0xffF8F8F8),
                                              mainTxtColor: Colors.black,
                                              radius: 12,
                                              padd: 16,
                                              //bColor: MyColors.primary2,
                                              hintColor: Colors.black54,
                                                bColor: Colors.transparent,
                                             
                                              pColor: MyColors.primary1,
                                            ),
                                                  ],
                                                )),
                                                SizedBox(width: 3.w),
                                                 Expanded(child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                     text_widget("CVV",
                                    color: Colors.black,
                                   fontSize: 14.sp,
                                    fontWeight: FontWeight.w700,
                                    ),
                                    SizedBox(height: 0.8.h),
                                    textFieldWithPrefixSuffuxIconAndHintText(
                                              "Write Here".tr,
                                              isEmail: true,
                              
                                              fillColor: Color(0xffF8F8F8),
                                              mainTxtColor: Colors.black,
                                              radius: 12,
                                              padd: 16,
                                              //bColor: MyColors.primary2,
                                              hintColor: Colors.black54,
                                                bColor: Colors.transparent,
                                             
                                              pColor: MyColors.primary1,
                                            ),
                                                  ],
                                                ))
                                              ],
                                             ),
             
              SizedBox(height: 15.h),
             
          // Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                    // Handle filters here
                  },
                  style: ElevatedButton.styleFrom(
                     elevation: 0,
                    backgroundColor: MyColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child:  Text(
                    "Add New",
                    style: GoogleFonts.plusJakartaSans(fontSize: 16, color: Colors.white,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
               
                              SizedBox(height: 12.h),
            ],
          ),
        ),
      ),
    ));
  }

 
}
