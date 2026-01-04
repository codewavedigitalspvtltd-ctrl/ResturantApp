import 'dart:ui';

import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/login_page.dart';
import 'package:foodapp/services/global.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:get/get.dart';

class ChooseUserType extends StatefulWidget {
  const ChooseUserType({super.key});

  @override
  State<ChooseUserType> createState() => _ChooseOrderTypeState();
}

class _ChooseOrderTypeState extends State<ChooseUserType> {
  String? selectedOption;

  Widget _optionTile({
    required String title,
    required String subtitle,
    required String value,
  }) {
    final isSelected = selectedOption == value;
    return GestureDetector(
      onTap: () => setState(() => selectedOption = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: isSelected ? MyColors.primary : Colors.grey.shade300,
              width: isSelected ? 2 : 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: GoogleFonts.lato(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Colors.black)),
                    const SizedBox(height: 6),
                    Text(subtitle,
                        style: GoogleFonts.lato(
                            fontSize: 14, color: Colors.grey.shade700)),
                  ]),
            ),
            const SizedBox(width: 10),
            Container(
              height: 24,
              width: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color: isSelected ? MyColors.primary : Colors.grey.shade400,
                    width: 2),
                color: isSelected ? MyColors.primary : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(Icons.check, color: Colors.white, size: 14)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Positioned.fill(
          //   child: Image.asset(
          //     "assets/images/background.png", // add this image in assets
          //     fit: BoxFit.cover,
          //   ),
          // ),
          // Dim overlay for readability
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3), // blur intensity
              child: Container(
                color: Colors.white.withOpacity(0.55), // soft white haze
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Time + bell already handled by system UI
                  SizedBox(height: 1.h),
                  Text(
                    "Welcome!",
                    style: GoogleFonts.lato(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w900,
                        color: Colors.black),
                  ),
                  const SizedBox(height: 4),
                  Text("Welcome to the Food App.",
                      style: GoogleFonts.lato(
                          fontSize: 16.sp, color: Colors.grey.shade600)),
                  const SizedBox(height: 20),

                  // Banner Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: FancyShimmerImage(
                      imageUrl:
                          'https://img.freepik.com/free-photo/top-view-table-full-delicious-food-composition_23-2149141352.jpg', // your image asset
                      width: double.infinity,
                      height: 22.h,
                      boxFit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 26),

                  Text("Choose User Type",
                      style: GoogleFonts.lato(
                          fontSize: 18.sp, fontWeight: FontWeight.w800)),

                  const SizedBox(height: 18),

                  // Option Cards
                  _optionTile(
                    title: "User",
                    subtitle:
                        "Order food from nearby restaurants, explore menus, add meals to your cart, and get fast delivery or pickup.",
                    value: "customer",
                  ),
                  _optionTile(
                    title: "Restaurant",
                    subtitle:
                        "Manage your restaurant dashboard, add food items, view and accept orders, update status, and track earnings.",
                    value: "restaurant",
                  ),

                  const Spacer(),

                  // Next Button
                  GestureDetector(
                    onTap: selectedOption == null
                        ? null
                        : () {
                            if (selectedOption == "customer") {
                              currentUser.userType = 'customer';
                              userType = 0;
                              Get.offAll(const LoginPage());
                            } else {
                              userType = 1;
                              currentUser.userType = 'restaurant';
                              Get.offAll(const LoginPage());
                            }
                          },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: double.infinity,
                      height: 6.h,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selectedOption == null
                            ? Colors.grey.shade300
                            : MyColors.primary,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Next",
                            style: GoogleFonts.lato(
                              color: selectedOption == null
                                  ? Colors.grey.shade600
                                  : Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(Icons.arrow_forward,
                              color: selectedOption == null
                                  ? Colors.grey.shade600
                                  : Colors.white,
                              size: 18),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
