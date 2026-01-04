import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/custoemr/all_reviews.dart';
import 'package:foodapp/page/home/custoemr/user_order_detail_view.dart';
import 'package:foodapp/page/home/custoemr/write_review.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class UserOrderDetail extends StatefulWidget {
  final String orderId;
  final bool isDelivered;
  final Map<String, dynamic> orderData;

  const UserOrderDetail({
    super.key,
    required this.orderId,
    required this.orderData,
    this.isDelivered = false,
  });

  @override
  State<UserOrderDetail> createState() => _UserOrderDetailState();
}

class _UserOrderDetailState extends State<UserOrderDetail> {
  String timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);

    if (diff.inMinutes < 1) return "Just now";
    if (diff.inMinutes < 60) return "${diff.inMinutes} min ago";
    if (diff.inHours < 24) return "${diff.inHours} hrs ago";

    return "${diff.inDays} days ago";
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.orderData;

    final items = List<Map<String, dynamic>>.from(data["items"]);
    final restaurantName = items.first["restaurantName"] ?? "Restaurant";
    final paymentMethod = data["paymentMethod"];
    final createdAt = (data["createdAt"] as Timestamp).toDate();
    final total = data["total"];
    final status = data["status"];

    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      /// ---------- Bottom buttons ----------
      floatingActionButton: widget.isDelivered
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                gradientButton(
                  "Add Review",
                  font: 15,
                  txtColor: MyColors.white,
                  ontap: () {
                    Get.to(() => WriteReviewsPage(
                          orderId: data["orderId"],
                          restaurantId: data["restaurantId"] ?? "",
                          userId: currentUser.id,
                        ));
                  },
                  width: 90,
                  height: 5.6,
                  radius: BorderRadius.circular(16.0),
                  isColor: true,
                  clr: MyColors.primary,
                  isGrediant: false,
                ),
                SizedBox(height: 2.h),
                gradientButton(
                  "Order Again",
                  font: 15,
                  txtColor: MyColors.white,
                  ontap: () {}, // TODO: reorder logic
                  width: 90,
                  height: 5.6,
                  radius: BorderRadius.circular(16.0),
                  isColor: true,
                  clr: MyColors.primary1,
                  isGrediant: false,
                ),
              ],
            )
          : const SizedBox(),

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

      /// ---------------- BODY ----------------
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2.h),

                /// ---------- Restaurant Card ----------
                Container(
                  width: Get.width,
                  decoration: BoxDecoration(
                    color: const Color(0xffFFF1CA),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset("assets/icons/res1.png", height: 3.6.h),
                            SizedBox(width: 2.w),
                            text_widget(
                              restaurantName,
                              fontSize: 14.5.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            const Spacer(),
                            text_widget(
                              "See on map",
                              fontSize: 13.sp,
                              color: const Color(0xffB36618),
                              decoration: TextDecoration.underline,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                        SizedBox(height: 1.h),
                        Row(
                          children: [
                            Icon(Icons.star,
                                color: const Color(0xffFFC529), size: 2.h),
                            SizedBox(width: 2.w),
                            text_widget(
                              "4.5",
                              fontSize: 13.4.sp,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(width: 2.w),
                            onPress(
                              ontap: () {
                                Get.to(() => ReviewsPage());
                              },
                              child: text_widget(
                                "See Reviews",
                                fontSize: 13.sp,
                                color: MyColors.primary1,
                                decoration: TextDecoration.underline,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 2.h),

                /// ---------- Order ID + Total ----------
                Row(
                  children: [
                    text_widget(
                      "#${data["orderId"]}",
                      fontWeight: FontWeight.w600,
                      color: MyColors.primary,
                    ),
                    const Spacer(),
                    text_widget(
                      "\$${total.toStringAsFixed(2)}",
                      fontWeight: FontWeight.w600,
                      color: MyColors.primary1,
                    ),
                  ],
                ),

                SizedBox(height: 1.h),

                /// ---------- Order time + payment ----------
                Row(
                  children: [
                    text_widget(
                      timeAgo(createdAt),
                      fontSize: 13.5.sp,
                      fontWeight: FontWeight.w400,
                    ),
                    const Spacer(),
                    Image.asset(
                      paymentMethod.contains("card")
                          ? "assets/icons/online.png"
                          : "assets/icons/pcash.png",
                      height: 2.h,
                    ),
                  ],
                ),

                SizedBox(height: 3.h),

                /// ---------- ITEMS LIST ----------
                ...items.map((item) {
                  return onPress(
                    ontap: () {
                      Get.to(() => UserOrderDetailView(item: item));
                    },
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 2.h),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 2,
                              blurRadius: 7,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  item["imageUrl"],
                                  height: 10.h,
                                  width: 10.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              SizedBox(width: 3.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    /// Food Name
                                    text_widget(
                                      item["name"],
                                      fontSize: 15.6.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    SizedBox(height: 1.2.h),

                                    /// Price
                                    Row(
                                      children: [
                                        text_widget(
                                          "\$${item["total"].toStringAsFixed(2)}",
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          color: MyColors.primary1,
                                        ),
                                      ],
                                    ),

                                    SizedBox(height: 1.2.h),

                                    /// Time estimate (static OR dynamic later)
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/icons/time.png",
                                          height: 2.h,
                                        ),
                                        SizedBox(width: 0.8.w),
                                        text_widget(
                                          "10–15 mins",
                                          fontSize: 13.7.sp,
                                          fontWeight: FontWeight.w600,
                                          color: const Color(0xff929090),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),

                SizedBox(height: 3.h),

                SizedBox(height: 10.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
