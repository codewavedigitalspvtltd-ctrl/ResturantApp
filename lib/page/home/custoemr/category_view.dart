import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/registration.dart/add_item.dart';
import 'package:foodapp/page/home/custoemr/pick_location.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
class CategoryView extends StatefulWidget {
  const CategoryView({super.key});

  @override
  State<CategoryView> createState() => _CategoryViewState();
}

class _CategoryViewState extends State<CategoryView> {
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
          title: text_widget("Food",
             fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
          ),
          centerTitle: true,
       
        
        ),
          body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal:22.0,vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
           SizedBox(height: 1.5.h),
                 textFieldWithPrefixSuffuxIconAndHintText(
                                        'Search  here...'.tr,
      
                                        fillColor: Colors.white,
                                        isPrefix: true,
                                        prefixIcon: "assets/icons/s1.png",
                                        isSuffix: true,
                                        suffixIcon: "assets/images/filter.png",
                                       
                                        mainTxtColor: Colors.black,
                                        radius: 30,
                                        padd: 16,
      
                                        bColor:Color(0xffE5E3E3),
                                       hintColor: Color(0xff868686),
      
                                        // pColor: MyColors.primary1,
                                      ),
                SizedBox(height: 3.h),
                CategorySelector(),
               
                  SizedBox(height: 4.h),
                  GridView.count(
                    childAspectRatio: 0.8,
  crossAxisCount: 4, // 4 items per row
  shrinkWrap: true, // so it won't take infinite height
  physics: NeverScrollableScrollPhysics(), // let parent scroll handle it
  children: List.generate(14, (index) {
    List imgs = [
      "assets/icons/res1.png",
      "assets/icons/res2.png",
      "assets/icons/res3.png",
      "assets/icons/res1.png",
      "assets/icons/res2.png",
      "assets/icons/res3.png",
      "assets/icons/res1.png",
            "assets/icons/res1.png",
      "assets/icons/res2.png",
      "assets/icons/res3.png",
      "assets/icons/res1.png",
      "assets/icons/res2.png",
      "assets/icons/res3.png",
      "assets/icons/res1.png",
      
    ];
    List txt = [
      "Burger King",
      "Starbucks",
      "Chipotle",
      "Hungry Bttes",
      "Burger King",
      "Starbucks",
      "Chipotle",
          "Burger King",
      "Starbucks",
      "Chipotle",
      "Hungry Bttes",
      "Burger King",
      "Starbucks",
      "Chipotle",
    ];

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            imgs[index],
            height: 7.h,
          ),
          SizedBox(height: 0.5.h),
          text_widget(
            txt[index],
            fontSize: 12.5.sp,
            color: Color(0xff1E1E1E),
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }),
)

              
              ],
            ),
          ),
        ),
    );
  }
}