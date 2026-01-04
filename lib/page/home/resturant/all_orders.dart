import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/resturant/order_detail.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../widgets/txt_field.dart';

class AllOrdersRes extends StatefulWidget {
  const AllOrdersRes({
    super.key,
  });

  @override
  State<AllOrdersRes> createState() => _AllOrdersResState();
}

class _AllOrdersResState extends State<AllOrdersRes> {
  int selectedIndex = 0;
  String searchQuery = "";

  /// 🔥 1. Firestore query for ongoing orders
  Stream<QuerySnapshot> ongoingOrdersStream() {
    return FirebaseFirestore.instance
        .collection("k_orders")
        // .where("restaurantId", isEqualTo: currentUser.id)
        .where("status", whereIn: [
      "pending",
      "accepted",
      "preparing",
      "onTheWay",
    ])
        // .orderBy("createdAt", descending: true)
        .snapshots();
  }

  /// 🔥 2. Firestore query for previous orders
  Stream<QuerySnapshot> previousOrdersStream() {
    return FirebaseFirestore.instance
        .collection("k_orders")
        .where("restaurantId", isEqualTo: currentUser.id)
        .where("status", whereIn: ["delivered", "cancelled"])
        .orderBy("createdAt", descending: true)
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        leadingWidth: 14.w,
        leading: Padding(
          padding: const EdgeInsets.only(left: 17),
          child: onPress(
            ontap: () => Get.back(),
            child: Image.asset("assets/icons/back.png", height: 6.h),
          ),
        ),
        title: text_widget(
          "Orders",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0),
          child: Column(
            children: [
              SizedBox(height: 2.h),

              /// -------------------------
              /// 🔥 Top Tabs
              /// -------------------------
              Row(
                children: [
                  Expanded(
                    child: gradientButton(
                      "Ongoing",
                      font: 15,
                      txtColor: const Color(0xffFFB823),
                      ontap: () => setState(() => selectedIndex = 0),
                      width: 90,
                      height: 5.6,
                      radius: BorderRadius.circular(16),
                      isColor: selectedIndex == 0,
                      bColor: const Color(0xffFFB823),
                      clr: selectedIndex == 0
                          ? const Color(0xffFFF1CA)
                          : Colors.transparent,
                      isGrediant: false,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: gradientButton(
                      "Previous",
                      font: 15,
                      txtColor: const Color(0xffFFB823),
                      ontap: () => setState(() => selectedIndex = 1),
                      width: 90,
                      height: 5.6,
                      radius: BorderRadius.circular(16),
                      isColor: selectedIndex == 1,
                      bColor: const Color(0xffFFB823),
                      clr: selectedIndex == 1
                          ? const Color(0xffFFF1CA)
                          : Colors.transparent,
                      isGrediant: false,
                    ),
                  ),
                ],
              ),

              /// -------------------------
              /// 🔥 Search Bar (Previous Only)
              /// -------------------------
              if (selectedIndex == 1) ...[
                SizedBox(height: 3.h),
                textFieldWithPrefixSuffuxIconAndHintText(
                  "Search here...",
                  fillColor: Colors.white,
                  isPrefix: true,
                  prefixIcon: "assets/icons/s1.png",
                  mainTxtColor: Colors.black,
                  radius: 30,
                  padd: 16,
                  bColor: const Color(0xffE5E3E3),
                  hintColor: const Color(0xff868686),
                  // ontap: (val) {
                  //   setState(() => searchQuery = val.trim().toLowerCase());
                  // },
                ),
              ],

              SizedBox(height: 3.h),

              /// -------------------------
              /// 🔥 ORDER LIST
              /// -------------------------
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: selectedIndex == 0
                      ? ongoingOrdersStream()
                      : previousOrdersStream(),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          snapshot.error.toString(),
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    }

                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                      return Center(
                        child: text_widget(
                          "No orders found",
                          fontSize: 17.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    }

                    var docs = snapshot.data!.docs;

                    /// FILTER SEARCH FOR PREVIOUS ORDERS
                    if (selectedIndex == 1 && searchQuery.isNotEmpty) {
                      docs = docs.where((d) {
                        final orderId = d["orderId"].toString();
                        final userName =
                            d["userName"]?.toString().toLowerCase() ?? "";
                        return orderId.contains(searchQuery) ||
                            userName.contains(searchQuery);
                      }).toList();
                    }

                    if (docs.isEmpty) {
                      return Center(
                        child: text_widget(
                          "No orders found",
                          fontSize: 17.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: docs.length,
                      padding: EdgeInsets.zero,
                      itemBuilder: (_, index) {
                        final order =
                            docs[index].data() as Map<String, dynamic>;

                        return _orderTile(order);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// -------------------------
  /// 🔥 ORDER TILE UI
  /// -------------------------
  Widget _orderTile(Map<String, dynamic> order) {
    return onPress(
      ontap: () {
        Get.to(
          OrderDetail(orderId: order["orderId"]),
        );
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
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Image.asset("assets/icons/salad.png", height: 10.h),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// -------------------------
                      /// ORDER ID + PRICE / ETA
                      /// -------------------------
                      Row(
                        children: [
                          text_widget(
                            "#${order["orderId"]}",
                            fontSize: 15.6.sp,
                            fontWeight: FontWeight.w600,
                          ),
                          const Spacer(),
                          selectedIndex == 0
                              ? Row(
                                  children: [
                                    Image.asset(
                                      "assets/icons/time.png",
                                      height: 2.h,
                                    ),
                                    SizedBox(width: 0.8.w),
                                    text_widget(
                                      "ETA ${order["eta"] ?? "10-15 mins"}",
                                      fontSize: 13.7.sp,
                                      color: const Color(0xff929090),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ],
                                )
                              : text_widget(
                                  "\$${order["totalPrice"]}",
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: MyColors.primary1,
                                ),
                        ],
                      ),

                      SizedBox(height: 1.2.h),

                      /// -------------------------
                      /// CUSTOMER NAME + PRICE
                      /// -------------------------
                      Row(
                        children: [
                          Image.asset("assets/icons/dp.png", height: 2.h),
                          SizedBox(width: 0.8.w),
                          text_widget(
                            order["userName"] ?? "Unknown User",
                            fontSize: 13.sp,
                            color: const Color(0xff929090),
                            fontWeight: FontWeight.w600,
                          ),
                          const Spacer(),
                          selectedIndex == 1
                              ? text_widget(
                                  "\$${order["totalPrice"]}",
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: MyColors.primary1,
                                )
                              : const SizedBox(),
                        ],
                      ),

                      SizedBox(height: 1.2.h),

                      /// -------------------------
                      /// STATUS OR ETA + TIME AGO
                      /// -------------------------
                      Row(
                        children: [
                          selectedIndex == 1
                              ? text_widget(
                                  order["status"].toString().toUpperCase(),
                                  fontSize: 13.7.sp,
                                  fontWeight: FontWeight.w600,
                                  color: MyColors.primary,
                                )
                              : Row(
                                  children: [
                                    Image.asset(
                                      "assets/icons/time.png",
                                      height: 2.h,
                                    ),
                                    SizedBox(width: 0.8.w),
                                    text_widget(
                                      order["eta"] ?? "10-15 mins",
                                      fontSize: 13.7.sp,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xff929090),
                                    ),
                                  ],
                                ),
                          const Spacer(),
                          text_widget(
                            _timeAgo(order["createdAt"]),
                            fontSize: 13.3.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// -------------------------
  /// 🔥 Time Ago Formatter
  /// -------------------------
  String _timeAgo(Timestamp ts) {
    final diff = DateTime.now().difference(ts.toDate());

    if (diff.inMinutes < 60) {
      return "${diff.inMinutes} min ago";
    } else if (diff.inHours < 24) {
      return "${diff.inHours} hrs ago";
    } else {
      return "${diff.inDays} days ago";
    }
  }
}
