import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/registration.dart/add_item.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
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
          title: text_widget("Contact Us",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
          ),
          centerTitle: true,
       
        
        ),
          body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal:22.0,vertical: 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
           children: [
            SizedBox(height: 1.5.h),
               textFieldWithPrefixSuffuxIconAndHintText(
                                        'Full Name'.tr,
      
                                        fillColor: Colors.white,
                                        mainTxtColor: Colors.black,
                                        radius: 12,
                                        padd: 16,
      
                                        bColor:Color(0xffE6E6E6),
                                        hintColor: Color(0xff868686),
                                        pColor: MyColors.primary1,
                                      ),
                                       SizedBox(height: 2.h),
                                        textFieldWithPrefixSuffuxIconAndHintText(
                                        'Email'.tr,
      
                                        fillColor: Colors.white,
                                        mainTxtColor: Colors.black,
                                        radius: 12,
                                        padd: 16,
      
                                        bColor:Color(0xffE6E6E6),
                                        hintColor: Color(0xff868686),
                                        pColor: MyColors.primary1,
                                      ),
                                       SizedBox(height: 2.h),
               textFieldWithPrefixSuffuxIconAndHintText(
                                        'Subject'.tr,
      
                                        fillColor: Colors.white,
                                        mainTxtColor: Colors.black,
                                        radius: 12,
                                        padd: 16,
      
                                        bColor:Color(0xffE6E6E6),
                                        hintColor: Color(0xff868686),
                                        pColor: MyColors.primary1,
                                      ),
                    SizedBox(height: 2.h),
               textFieldWithPrefixSuffuxIconAndHintText(
                                        'Description'.tr,
      
                                        fillColor: Colors.white,
                                        mainTxtColor: Colors.black,
                                        radius: 12,
                                        padd: 16,
                                        line: 6,
      
                                        bColor:Color(0xffE6E6E6),
                                        hintColor: Color(0xff868686),
                                        pColor: MyColors.primary1,
                                      ),
                   
                    SizedBox(height: 12.h),
                    gradientButton(
                                      "Send",
                                      font: 15,
                                      txtColor: MyColors.white,
                                      ontap: () {
                                        // Get.to(ResetPassword());
                                
                                      },

                                      width: 90,
                                      height: 5.6,
                                      radius: BorderRadius.circular(16.0),
                                      isColor: true,
                                      isGrediant: false,
                                      clr: MyColors.primary,
                                    ),
                       
                                    SizedBox(height: 5.h),

                  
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
