import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/login_page.dart';
import 'package:foodapp/services/global.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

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
    required IconData icon,
  }) {
    final isSelected = selectedOption == value;
    return GestureDetector(
      onTap: () => setState(() => selectedOption = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isSelected ? MyColors.primary : const Color(0xffEAEAEA),
            width: isSelected ? 1.8 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? MyColors.primary.withOpacity(0.16)
                  : Colors.black.withOpacity(0.04),
              blurRadius: isSelected ? 18 : 10,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 260),
              height: 56,
              width: 56,
              decoration: BoxDecoration(
                color: MyColors.primary.withOpacity(isSelected ? 0.18 : 0.1),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                icon,
                color: MyColors.primary,
                size: 28,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.lato(
                      fontSize: 17.5,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: GoogleFonts.lato(
                      fontSize: 14,
                      height: 1.35,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              height: 24,
              width: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? MyColors.primary : Colors.grey.shade400,
                  width: 2,
                ),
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
      backgroundColor: const Color(0xffFFF8F2),
      body: Stack(
        children: [
          Positioned(
            top: -70,
            right: -30,
            child: Container(
              height: 210,
              width: 210,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xffFFB98A).withOpacity(0.32),
              ),
            ),
          ),
          Positioned(
            top: 130,
            left: -60,
            child: Container(
              height: 180,
              width: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xffFFD9BF).withOpacity(0.45),
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 1.h),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          MyColors.primary.withOpacity(0.12),
                          Colors.white,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(
                        color: MyColors.primary.withOpacity(0.16),
                      ),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: MyColors.primary.withOpacity(0.10),
                          blurRadius: 24,
                          offset: const Offset(0, 12),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: MyColors.primary.withOpacity(0.10),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            "Welcome to Snag A Meal",
                            style: GoogleFonts.lato(
                              color: MyColors.primary,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          "Select your account type",
                          style: GoogleFonts.lato(
                            fontSize: 21.sp,
                            height: 1.15,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xff1F1F1F),
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          "Continue as a customer or restaurant to access the features made for you.",
                          style: GoogleFonts.lato(
                            fontSize: 14.5.sp,
                            height: 1.35,
                            color: const Color(0xff666666),
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Row(
                          children: [
                            _heroPill(Icons.shopping_bag_outlined, "Order"),
                            SizedBox(width: 2.w),
                            _heroPill(Icons.storefront_outlined, "Manage"),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    "Select your role",
                    style: GoogleFonts.lato(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "You can sign in or create an account after choosing one option.",
                    style: GoogleFonts.lato(
                      fontSize: 14.sp,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  _optionTile(
                    title: "Customer",
                    subtitle:
                        "Browse restaurants, explore menus, place orders, and track your meals with ease.",
                    value: "customer",
                    icon: Icons.lunch_dining_outlined,
                  ),
                  _optionTile(
                    title: "Restaurant",
                    subtitle:
                        "Manage your menu, handle incoming orders, and keep your restaurant running smoothly.",
                    value: "restaurant",
                    icon: Icons.store_mall_directory_outlined,
                  ),
                  SizedBox(height: 2.h),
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
                      duration: const Duration(milliseconds: 220),
                      width: double.infinity,
                      height: 6.2.h,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selectedOption == null
                            ? Colors.grey.shade300
                            : MyColors.primary,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: selectedOption == null
                            ? []
                            : [
                                BoxShadow(
                                  color: MyColors.primary.withOpacity(0.28),
                                  blurRadius: 18,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Continue",
                            style: GoogleFonts.lato(
                              color: selectedOption == null
                                  ? Colors.grey.shade600
                                  : Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward,
                            color: selectedOption == null
                                ? Colors.grey.shade600
                                : Colors.white,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 1.2.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _heroPill(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xffFFF4EC),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: MyColors.primary, size: 16),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.lato(
              color: const Color(0xff333333),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
