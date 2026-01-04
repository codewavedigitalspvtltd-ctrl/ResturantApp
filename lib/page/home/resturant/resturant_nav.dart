import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/custoemr/search_page.dart';
import 'package:foodapp/page/home/resturant/all_orders.dart';
import 'package:foodapp/page/home/resturant/profile_page.dart';
import 'package:foodapp/page/home/resturant/resturant_home.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';

import 'package:responsive_sizer/responsive_sizer.dart';


class BottomNavRes extends StatefulWidget {
  const BottomNavRes({super.key});

  @override
  State<BottomNavRes> createState() => _BottomNavResState();
}

class _BottomNavResState extends State<BottomNavRes> {
  
  @override
  Widget build(BuildContext context) {
    return  GetBuilder<NavControllerD1>(
            init: NavControllerD1(),
            builder: (NavControllerD1 con) => Scaffold(
      backgroundColor: Colors.white,
       resizeToAvoidBottomInset: false,
            body: Stack(
              children: [
                con.selectedIndex==0?RestaurantHome():
                con.selectedIndex==1?SearchPage():
                con.selectedIndex==2?AllOrdersRes():   ProfilePageRes()
            //  selectedIndex == 0
            //         ? ReportInjury(
                  
            //           )
            //         : selectedIndex == 2
            //             ? EmergencyPage(
                            
            //               )
            //             : SafetyInspection()
              ],
            ),
      bottomNavigationBar:con.isVisible? Stack(
        alignment: Alignment.bottomCenter,
        children: [
         
          Container(
            height: 12.h,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              spreadRadius: 1,
              blurRadius: 50,
              offset: Offset(0, -3), // changes position of shadow
            ),
          ],
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
      
      
      
              ),
              
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal:26.0,vertical: 10),
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  children: [
                    InkWell(
                      onTap: (){
                        con.onItemTapped(0);
                      },
                      child: Column(
                        children: [
                          Spacer(),
                          CircleAvatar(
                            radius: 2.5.h,
                            backgroundColor: con.selectedIndex==0? MyColors.primary:Colors.transparent,

                            child: Image.asset("assets/icons/n1.png",height: 2.7.h,
                                               color:con.selectedIndex==0? MyColors.white:Color(0xffC2C2C2),
                            ),
                          ),
                          Spacer(),
                          text_widget("Home".tr,
                          fontSize: 13.4.sp,
                            color:con.selectedIndex==0? MyColors.primary:Color(0xff9B9B9B),
                            fontWeight: con.selectedIndex==0?FontWeight.w600:FontWeight.w500
                          ),
                          Spacer(),
                        ],
                      ),
                    ),
                    Spacer(),
                    
                    InkWell(
                      onTap: (){
                        con.onItemTapped(1);
                      },
                      child: Column(
                        children: [
                          Spacer(),
                         CircleAvatar(
                            radius: 2.5.h,
                            backgroundColor: con.selectedIndex==1? MyColors.primary:Colors.transparent,

                            child: Image.asset("assets/icons/n2.png",height: 2.7.h,
                                               color:con.selectedIndex==1? MyColors.white:Color(0xffC2C2C2),
                            ),
                          ),
                          Spacer(),
                          text_widget("Search".tr,
                          fontSize: 13.4.sp,
                            color:con.selectedIndex==1? MyColors.primary:Color(0xff9B9B9B),
                            fontWeight: con.selectedIndex==1?FontWeight.w600:FontWeight.w500
                          ),
                          Spacer(),
                      
                        ],
                      ),
                    ),
                     Spacer(),
                    
                    InkWell(
                      onTap: (){
                        con.onItemTapped(2);
                      },
                      child: Column(
                        children: [
                          Spacer(),
                          CircleAvatar(
                            radius: 2.5.h,
                            backgroundColor: con.selectedIndex==2? MyColors.primary:Colors.transparent,

                            child: Image.asset("assets/icons/n3.png",height: 2.7.h,
                                               color:con.selectedIndex==2? MyColors.white:Color(0xffC2C2C2),
                            ),
                          ),
                          Spacer(),
                          text_widget("Orders".tr,
                          fontSize: 13.4.sp,
                            color:con.selectedIndex==2? MyColors.primary:Color(0xff9B9B9B),
                            fontWeight: con.selectedIndex==2?FontWeight.w600:FontWeight.w500
                          ),
                          Spacer(),
                      
                        ],
                      ),
                    ),
                     Spacer(),
                    
                    InkWell(
                      onTap: (){
                        con.onItemTapped(3);
                      },
                      child: Column(
                        children: [
                          Spacer(),
                          CircleAvatar(
                            radius: 2.5.h,
                            backgroundColor: con.selectedIndex==3? MyColors.primary:Colors.transparent,

                            child: Image.asset("assets/icons/n4.png",height: 2.7.h,
                                               color:con.selectedIndex==3? MyColors.white:Color(0xffC2C2C2),
                            ),
                          ),
                          Spacer(),
                          text_widget("Profile".tr,
                          fontSize: 13.4.sp,
                            color:con.selectedIndex==3? MyColors.primary:Color(0xff9B9B9B),
                            fontWeight: con.selectedIndex==3?FontWeight.w600:FontWeight.w500
                          ),
                          Spacer(),
                      
                        ],
                      ),
                    ),
                    //  Spacer(),
                    
                    // InkWell(
                    //   onTap: (){
                    //     con.onItemTapped(3);
                    //   },
                    //   child: Column(
                    //     children: [
                    //       Spacer(),
                    //       Image.asset("assets/icons/n4.png",height: 3.6.h,
                    //     color:con.selectedIndex==3? MyColors.primary:Color(0xff9B9B9B),
                    //       ),
                    //       Spacer(),
                    //       text_widget("Orders",
                    //       fontSize: 13.sp,
                    //        color:con.selectedIndex==3? MyColors.primary:Color(0xff9B9B9B),
                    //           fontWeight: con.selectedIndex==3?FontWeight.w600:FontWeight.w500
                    //       ),
                    //       Spacer(),
                      
                    //     ],
                    //   ),
                    // ),
                    //  Spacer(),
                    
                    // InkWell(
                    //   onTap: (){
                    //     con.onItemTapped(4);
                    //   },
                    //   child: Column(
                    //     children: [
                    //       Spacer(),
                    //       Image.asset("assets/icons/n5.png",height: 3.6.h,
                    //     color:con.selectedIndex==4? MyColors.primary:Color(0xff9B9B9B),
                    //       ),
                    //       Spacer(),
                    //       text_widget("Profile",
                    //       fontSize: 13.sp,
                    //        color:con.selectedIndex==4? MyColors.primary:Color(0xff9B9B9B),
                    //           fontWeight: con.selectedIndex==4?FontWeight.w600:FontWeight.w500
                    //       ),
                    //       Spacer(),
                      
                    //     ],
                    //   ),
                    // ),
                
                  ],
                ),
              ),
            ),
          ),
        
        ],
      ):SizedBox(),
    ));
  }
}


class NavControllerD1 extends GetxController {
 int selectedIndex = 0;
bool isVisible =true;

 void onItemTapped(int index) {
  
      selectedIndex = index;
    update();
  }
}