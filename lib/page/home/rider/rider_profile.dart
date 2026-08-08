import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/rider_demo.dart';
import 'package:foodapp/page/auth/choose_user.dart';
import 'package:foodapp/page/home/custoemr/contact_us.dart';
import 'package:foodapp/page/home/custoemr/policy_page.dart';
import 'package:foodapp/page/home/custoemr/user_change_password.dart';
import 'package:foodapp/services/auth.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/account_deletion.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RiderProfilePage extends StatelessWidget {
  const RiderProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RiderDemoController>(
      builder: (controller) => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          elevation: 0,
          title: const Text(
            'Rider Profile',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: gradientButton(
          'Logout',
          font: 15,
          txtColor: Colors.white,
          ontap: () async {
            controller.resetDemo();
            await Get.find<AuthServices>().logOut();
            Get.offAll(const ChooseUserType());
          },
          width: 90,
          height: 5.6,
          radius: BorderRadius.circular(16),
          isColor: true,
          isGrediant: false,
          clr: MyColors.primary,
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 120),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: MyColors.primary,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 34,
                      backgroundColor: Colors.white24,
                      backgroundImage: controller.profileImageProvider,
                      child: controller.profileImageProvider == null
                          ? const Icon(
                              Icons.delivery_dining,
                              color: Colors.white,
                              size: 32,
                            )
                          : null,
                    ),
                    SizedBox(width: 4.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentUser.name.isEmpty
                                ? 'Rider'
                                : currentUser.name,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 0.4.h),
                          Text(
                            currentUser.email.isEmpty
                                ? 'rider@app.com'
                                : currentUser.email,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.88),
                            ),
                          ),
                          SizedBox(height: 0.4.h),
                          Text(
                            currentUser.phone.isEmpty
                                ? '+92 300 0000000'
                                : currentUser.phone,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.88),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 2.h),
              _tile(
                icon: Icons.storefront_outlined,
                title: 'Assigned Restaurant',
                subtitle: controller.assignedRestaurantName,
              ),
              _tile(
                icon: controller.isOnline
                    ? Icons.toggle_on_outlined
                    : Icons.toggle_off_outlined,
                title: 'Shift Status',
                subtitle: controller.isOnline ? 'Online' : 'Offline',
              ),
              _actionTile(
                icon: Icons.lock_outline,
                title: 'Change Password',
                ontap: () => Get.to(const UserChangePassword()),
              ),
              _actionTile(
                icon: Icons.support_agent_outlined,
                title: 'Contact Us',
                ontap: () => Get.to(const ContactUs()),
              ),
              _actionTile(
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy & Terms',
                ontap: () => Get.to(const PrivacyPage()),
              ),
              _actionTile(
                icon: Icons.delete_outline,
                title: 'Delete Account',
                color: Colors.red.shade700,
                ontap: () => showDeleteAccountDialog(
                  context,
                  onDeleted: controller.resetDemo,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xffF0F0F0)),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Icon(icon, color: MyColors.primary),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontSize: 13.5.sp,
                  ),
                ),
                SizedBox(height: 0.4.h),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15.4.sp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionTile({
    required IconData icon,
    required String title,
    required VoidCallback ontap,
    Color? color,
  }) {
    return InkWell(
      onTap: ontap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xffF0F0F0)),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            Icon(icon, color: color ?? MyColors.primary),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w600,
                  fontSize: 15.sp,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 18),
          ],
        ),
      ),
    );
  }
}
