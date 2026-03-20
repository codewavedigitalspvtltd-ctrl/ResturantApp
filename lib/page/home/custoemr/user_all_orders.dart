import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/custoemr/user_order_detail.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../widgets/txt_field.dart';

class UserAllOrders extends StatefulWidget {
  const UserAllOrders({super.key});

  @override
  State<UserAllOrders> createState() => _UserAllOrdersState();
}

class _UserAllOrdersState extends State<UserAllOrders> {
  int selectedIndex = 0; // 0 = Ongoing, 1 = Previous

  Stream<QuerySnapshot> getOrdersStream() {
    return FirebaseFirestore.instance
        .collection("k_orders")
        .where("userId", isEqualTo: currentUser.id)
        // .orderBy("createdAt", descending: true)
        .snapshots();
  }

  bool isOngoing(String status) {
    return !(status == "delivered" || status == "cancelled");
  }

  String timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);

    if (diff.inMinutes < 1) return "Just now";
    if (diff.inMinutes < 60) return "${diff.inMinutes} min ago";
    if (diff.inHours < 24) return "${diff.inHours} hrs ago";

    return "${diff.inDays} days ago";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          "Orders",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: StreamBuilder<QuerySnapshot>(
          stream: getOrdersStream(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final docs = snapshot.data!.docs;

            final ongoingOrders =
                docs.where((d) => isOngoing(d["status"])).toList();

            final previousOrders =
                docs.where((d) => !isOngoing(d["status"])).toList();

            final showList =
                selectedIndex == 0 ? ongoingOrders : previousOrders;

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 2.h),

                    /// ------------------ Tabs ------------------
                    Row(
                      children: [
                        Expanded(
                          child: gradientButton(
                            "Ongoing",
                            font: 15,
                            txtColor: const Color(0xffFFB823),
                            ontap: () => setState(() {
                              selectedIndex = 0;
                            }),
                            radius: BorderRadius.circular(16.0),
                            isColor: selectedIndex == 0,
                            bColor: const Color(0xffFFB823),
                            clr: selectedIndex == 0
                                ? const Color(0xffFFF1CA)
                                : Colors.transparent,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: gradientButton(
                            "Previous",
                            font: 15,
                            txtColor: const Color(0xffFFB823),
                            ontap: () => setState(() {
                              selectedIndex = 1;
                            }),
                            radius: BorderRadius.circular(16.0),
                            isColor: selectedIndex == 1,
                            bColor: const Color(0xffFFB823),
                            clr: selectedIndex == 1
                                ? const Color(0xffFFF1CA)
                                : Colors.transparent,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 3.h),

                    /// ------------------ Search (only for previous orders) ------------------
                    if (selectedIndex == 1)
                      textFieldWithPrefixSuffuxIconAndHintText(
                        'Search here...',
                        prefixIcon: "assets/icons/s1.png",
                        isPrefix: true,
                        fillColor: Colors.white,
                        radius: 30,
                        hintColor: const Color(0xff868686),
                        mainTxtColor: Colors.black,
                        padd: 16,
                      ),

                    SizedBox(height: 3.h),

                    /// ------------------ Orders List ------------------
                    ...showList.map((doc) {
                      final data = doc.data() as Map<String, dynamic>;

                      final List items = data["items"];
                      final firstItem = items.first;

                      return onPress(
                        ontap: () {
                          Get.to(
                            UserOrderDetail(
                              orderId: data["orderId"],
                              isDelivered: data["status"] == "delivered",
                              orderData: data,
                            ),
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
                              padding: const EdgeInsets.all(14.0),
                              child: Row(
                                children: [
                                  /// Food image
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.network(
                                      firstItem["imageUrl"],
                                      height: 10.h,
                                      width: 10.h,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  SizedBox(width: 3.w),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        /// Row 1: Order ID + Payment
                                        Row(
                                          children: [
                                            text_widget(
                                              "#${data["orderId"]}",
                                              fontSize: 15.6.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            const Spacer(),
                                            Row(
                                              children: [
                                                // Image.asset(
                                                //   data["paymentMethod"]
                                                //           .toLowerCase()
                                                //           .contains("card")
                                                //       ? "assets/images/master.png"
                                                //       : "assets/images/cash.png",
                                                //   height: 2.h,
                                                // ),
                                                // SizedBox(width: 2.w),
                                                text_widget(
                                                  "\$${data["total"].toStringAsFixed(2)}",
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color: MyColors.primary1,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),

                                        SizedBox(height: 1.2.h),

                                        /// Row 2: Restaurant name + rating
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/icons/res1.png",
                                              height: 2.h,
                                            ),
                                            SizedBox(width: 0.8.w),
                                            text_widget(
                                              firstItem["restaurantName"] ?? "",
                                              fontSize: 13.sp,
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0xff929090),
                                            ),
                                            const Spacer(),
                                            text_widget(
                                              "4.5",
                                              color: Colors.black,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13.sp,
                                            ),
                                            SizedBox(width: 1.w),
                                            Icon(
                                              Icons.star,
                                              color: const Color(0xffFFC529),
                                              size: 1.4.h,
                                            ),
                                          ],
                                        ),

                                        SizedBox(height: 1.2.h),

                                        /// Row 3: Time + how long ago
                                        Row(
                                          children: [
                                            Row(
                                              children: [
                                                Image.asset(
                                                  "assets/icons/time.png",
                                                  height: 2.h,
                                                ),
                                                SizedBox(width: 0.8.w),
                                                text_widget(
                                                  "10-15 mins",
                                                  fontSize: 13.7.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color:
                                                      const Color(0xff929090),
                                                ),
                                              ],
                                            ),
                                            const Spacer(),
                                            text_widget(
                                              timeAgo((data["createdAt"]
                                                      as Timestamp)
                                                  .toDate()),
                                              fontSize: 13.3.sp,
                                              fontWeight: FontWeight.w400,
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
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
