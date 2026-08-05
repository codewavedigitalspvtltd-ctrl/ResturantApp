import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/rider/rider_deliveries.dart';
import 'package:foodapp/page/home/rider/rider_earnings.dart';
import 'package:foodapp/page/home/rider/rider_home.dart';
import 'package:foodapp/page/home/rider/rider_profile.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class BottomNavRider extends StatefulWidget {
  const BottomNavRider({super.key});

  @override
  State<BottomNavRider> createState() => _BottomNavRiderState();
}

class _BottomNavRiderState extends State<BottomNavRider> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<NavControllerRider>(
      init: NavControllerRider(),
      builder: (NavControllerRider con) => Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            con.selectedIndex == 0
                ? const RiderHomePage()
                : con.selectedIndex == 1
                    ? const RiderDeliveriesPage()
                    : con.selectedIndex == 2
                        ? const RiderEarningsPage()
                        : const RiderProfilePage(),
          ],
        ),
        bottomNavigationBar: con.isVisible
            ? Stack(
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
                          offset: const Offset(0, -3),
                        ),
                      ],
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26.0,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          _navItem(con, 0, 'Home', "assets/icons/n1.png"),
                          const Spacer(),
                          _navItem(con, 1, 'Trips', "assets/icons/n2.png"),
                          const Spacer(),
                          _navItem(con, 2, 'Earnings', "assets/icons/n3.png"),
                          const Spacer(),
                          _navItem(con, 3, 'Profile', "assets/icons/n4.png"),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            : const SizedBox(),
      ),
    );
  }

  Widget _navItem(
    NavControllerRider con,
    int index,
    String label,
    String icon,
  ) {
    final isSelected = con.selectedIndex == index;
    return InkWell(
      onTap: () => con.onItemTapped(index),
      child: Column(
        children: [
          const Spacer(),
          CircleAvatar(
            radius: 2.5.h,
            backgroundColor:
                isSelected ? MyColors.primary : Colors.transparent,
            child: Image.asset(
              icon,
              height: 2.5.h,
              color: isSelected ? MyColors.white : const Color(0xffC2C2C2),
            ),
          ),
          const Spacer(),
          text_widget(
            label,
            fontSize: 13.2.sp,
            color: isSelected ? MyColors.primary : const Color(0xff9B9B9B),
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

class NavControllerRider extends GetxController {
  int selectedIndex = 0;
  bool isVisible = true;

  void onItemTapped(int index) {
    selectedIndex = index;
    update();
  }
}
