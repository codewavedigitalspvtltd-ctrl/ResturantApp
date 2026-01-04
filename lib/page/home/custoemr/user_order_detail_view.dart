import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class UserOrderDetailView extends StatefulWidget {
  final Map<String, dynamic> item;   // 👈 receives REAL order item from previous page
  final DateTime? orderTime;         // optional
  final bool isReview;

  const UserOrderDetailView({
    super.key,
    required this.item,
    this.orderTime,
    this.isReview = false,
  });

  @override
  State<UserOrderDetailView> createState() => _UserOrderDetailViewState();
}

class _UserOrderDetailViewState extends State<UserOrderDetailView> {
  String timeAgo(DateTime time) {
    final diff = DateTime.now().difference(time);

    if (diff.inMinutes < 1) return "Just now";
    if (diff.inMinutes < 60) return "${diff.inMinutes} min ago";
    if (diff.inHours < 24) return "${diff.inHours} hrs ago";
    return "${diff.inDays} days ago";
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    final name = item["name"] ?? "Food Item";
    final image = item["imageUrl"];
    final quantity = item["quantity"] ?? 1;
    final description = item["description"] ?? "";
    final note = item["note"] ?? "No note added";
    final addons = List<Map<String, dynamic>>.from(item["addons"] ?? []);
    final total = item["total"] ?? 0.0;

    final orderTime = widget.orderTime ?? DateTime.now();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 14.w,
        leading: Padding(
          padding: const EdgeInsets.only(left: 17.0),
          child: onPress(
            ontap: () => Get.back(),
            child: Image.asset("assets/icons/back.png", height: 6.h),
          ),
        ),
        title: text_widget(
          "Order Details",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2.h),

                /// ---------------- FOOD IMAGE ----------------
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.network(
                    image,
                    width: Get.width,
                    height: 25.h,
                    fit: BoxFit.cover,
                  ),
                ),

                SizedBox(height: 3.h),

                /// ---------------- FOOD NAME ----------------
                text_widget(
                  name,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),

                SizedBox(height: 1.3.h),

                Row(
                  children: [
                    Image.asset("assets/icons/time.png", height: 2.h),
                    SizedBox(width: 1.4.w),
                    text_widget(
                      "10–15 mins",
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff929090),
                    ),
                    const Spacer(),
                    text_widget(
                      timeAgo(orderTime),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff929090),
                    ),
                  ],
                ),

                SizedBox(height: 3.h),

                /// ---------------- PRICE + QTY ----------------
                Row(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        text_widget(
                          "\$",
                          height: 2.2,
                          fontSize: 15.sp,
                          color: MyColors.primary1,
                          fontWeight: FontWeight.w600,
                        ),
                        text_widget(
                          total.toStringAsFixed(2),
                          fontSize: 23.sp,
                          color: MyColors.primary1,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                    const Spacer(),
                    text_widget(
                      "Quantity: ${quantity.toString().padLeft(2, '0')}",
                      fontSize: 16.3.sp,
                    ),
                  ],
                ),

                SizedBox(height: 2.5.h),

                /// ---------------- DESCRIPTION ----------------
                if (description.isNotEmpty)
                  text_widget(
                    description,
                    fontSize: 15.sp,
                    color: const Color(0xff858992),
                  ),

                SizedBox(height: 2.5.h),

                /// ---------------- ADDONS ----------------
                if (addons.isNotEmpty) ...[
                  text_widget(
                    "Choice of Add-ons",
                    fontWeight: FontWeight.bold,
                    fontSize: 17.sp,
                  ),
                  SizedBox(height: 2.h),

                  ...addons.map((addon) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 2.h),
                      child: Row(
                        children: [
                          Image.asset("assets/icons/f3.png", height: 5.6.h),
                          SizedBox(width: 3.w),
                          text_widget(
                            addon["name"],
                            fontSize: 15.sp,
                          ),
                          const Spacer(),
                          text_widget(
                            "+\$${addon['price']}",
                            fontSize: 15.sp,
                          ),
                          SizedBox(width: 2.w),
                          Image.asset("assets/icons/radio.png", height: 2.6.h),
                        ],
                      ),
                    );
                  }).toList(),
                ],

                SizedBox(height: 2.h),

                /// ---------------- NOTE ----------------
                Container(
                  width: Get.width,
                  decoration: BoxDecoration(
                    color: const Color(0xffF6F6F6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        text_widget("Note:", fontSize: 15.sp),
                        SizedBox(height: 0.5.h),
                        text_widget(
                          note,
                          fontSize: 14.sp,
                          color: const Color(0xff858992),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 3.h),

                /// ---------------- REVIEW BLOCK (IF DELIVERED) ----------------
                if (widget.isReview)
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xffEEEEEE)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset("assets/icons/user.png", height: 6.h),
                              SizedBox(width: 3.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  text_widget(
                                    "Your Review",
                                    fontSize: 14.7.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(height: 0.4.h),
                                  Image.asset("assets/icons/star.png",
                                      height: 1.4.h),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 1.4.h),
                          text_widget(
                            "Your review goes here...",
                            fontSize: 12.6.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                    ),
                  ),

                SizedBox(height: 10.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}