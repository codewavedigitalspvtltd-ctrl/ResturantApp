import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class NotificationsPage extends StatelessWidget {
   NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
       appBar: AppBar(
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.white,
           leading: Padding(
            padding:  EdgeInsets.only(left:17.0),
            child: onPress(
              ontap: (){
                Get.back();
              },
              child: Image.asset("assets/icons/back.png",height: 6.h,)),
          ),

          title: Text(
            'Notifications',
            style: GoogleFonts.plusJakartaSans(
              fontWeight: FontWeight.bold,
              color: Colors.black,
         fontSize: 18.6.sp,
            ),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
        ),
      body: ListView(
        padding:  EdgeInsets.symmetric(horizontal:22),
        children: [
          SizedBox(height: 1.5.h),
          // Unread Section
          _buildSectionTitle("Unread Notification"),
           SizedBox(height: 12),
          _buildNotificationCard(
            title: "Notification Heading",
            description:
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been",
            time: "2 Hours ago",
            color: MyColors.primary1,
          ),
          _buildNotificationCard(
            title: "Notification Heading",
            description:
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been",
            time: "2 Hours ago",
            color: MyColors.primary1,
          ),
          _buildNotificationCard(
            title: "Notification Heading",
            description:
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been",
            time: "2 Hours ago",
            color: MyColors.primary1,
          ),

           SizedBox(height: 24),

          // Read Section
          _buildSectionTitle("Read Notification"),
           SizedBox(height: 12),
          _buildNotificationCard(
            title: "Notification Heading",
            description:
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been",
            time: "2 Hours ago",
            color: Color(0xffBBBBBB),
          ),
          _buildNotificationCard(
            title: "Notification Heading",
            description:
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been",
            time: "2 Hours ago",
            color: Color(0xffBBBBBB),
          ),
        ],
      ),
    );
  }

  /// Section Title with divider
  Widget _buildSectionTitle(String title) {
    return Row(
      children: [
        Text(
          title,
          style:  GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            color: MyColors.primary1,
          ),
        ),
         SizedBox(width: 8),
        Expanded(
          child: Divider(
            color: Colors.grey.shade300,
            thickness: 1,
          ),
        ),
      ],
    );
  }

  /// Notification Card
  Widget _buildNotificationCard({
    required String title,
    required String description,
    required String time,
    required Color color,
  }) {
    return Container(
      margin:  EdgeInsets.symmetric(vertical: 8),
      padding:  EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset:  Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left colored bar
          Container(
            width: 6,
            height: 60,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
           SizedBox(width: 12),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title + Time
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style:  GoogleFonts.plusJakartaSans(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      time,
                      style:  GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                 SizedBox(height: 6),
                Text(
                  description,
                  style:  GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
