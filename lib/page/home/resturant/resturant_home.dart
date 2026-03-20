import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/custoemr/notification_page.dart';
import 'package:foodapp/page/home/resturant/all_deals.dart';
import 'package:foodapp/page/home/resturant/order_detail.dart';
import 'package:foodapp/page/home/resturant/resturant_nav.dart';
import 'package:foodapp/page/home/resturant/resturant_view.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/services/order_flow.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RestaurantHome extends StatefulWidget {
  const RestaurantHome({super.key});

  @override
  State<RestaurantHome> createState() => _RestaurantHomeState();
}

class _RestaurantHomeState extends State<RestaurantHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          backgroundColor: Colors.white,
          elevation: 0,
          leadingWidth: 18.w,
          leading: Padding(
            padding: const EdgeInsets.only(left: 22.0),
            child: onPress(
                ontap: () {
                  Get.to(const RestaurantView());
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: FancyShimmerImage(
                    imageUrl: currentUser.profileImg,
                    height: 12.h,
                    boxFit: BoxFit.cover,
                    width: 12.h,
                  ),
                )),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              text_widget(
                currentUser.name,
                fontSize: 16.3.sp,
                fontWeight: FontWeight.w600,
                color: MyColors.primary1,
              ),
              SizedBox(height: 0.5.h),
              text_widget(
                  currentUser.address.isEmpty
                      ? 'No address set'
                      : currentUser.address,
                  fontSize: 13.sp,
                  color: const Color(0xffBFBFBF),
                  fontWeight: FontWeight.w600),
            ],
          ),
          centerTitle: false,
          actions: [
            onPress(
                ontap: () {
                  Get.to(NotificationsPage());
                },
                child: Image.asset(
                  "assets/icons/bell.png",
                  height: 4.5.h,
                )),
            SizedBox(width: 4.w),
          ]),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 1.5.h),
              Row(
                children: [
                  text_widget(
                    "Your Ongoing Deals",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  const Spacer(),
                  onPress(
                    ontap: () {
                      Get.to(const AllDeals());
                    },
                    child: text_widget(
                      "See All",
                      fontSize: 14.8.sp,
                      fontWeight: FontWeight.w600,
                      color: MyColors.primary1,
                      decoration: TextDecoration.underline,
                    ),
                  )
                ],
              ),
              SizedBox(height: 2.5.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ...List.generate(2, (index) {
                      return onPress(
                        ontap: () {
                          // Get.to(const FoodDetailView(
                          //   isEdit: true,
                          // ));
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 18.0),
                          child: Container(
                            width: 75.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(19),
                              color: const Color(0xffFD2929),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  "assets/images/pizza.png",
                                ),
                                SizedBox(height: 0.4.h),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12.0, vertical: 12),
                                  child: Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          text_widget(
                                            "Deal Name Here",
                                            fontSize: 17.5.sp,
                                            color: MyColors.white,
                                            fontWeight: FontWeight.w700,
                                          ),
                                          SizedBox(height: 0.9.h),
                                          text_widget(
                                            "Chicken, Cheese and pineapple",
                                            fontSize: 14.sp,
                                            color: MyColors.white,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          text_widget(
                                            "\$10.35",
                                            fontSize: 17.5.sp,
                                            color: MyColors.white,
                                            fontWeight: FontWeight.w700,
                                          ),
                                          SizedBox(height: 0.9.h),
                                          Row(
                                            children: [
                                              Image.asset(
                                                "assets/icons/pin1.png",
                                                height: 2.6.h,
                                                color: Colors.white,
                                              ),
                                              SizedBox(width: 2.w),
                                              Image.asset(
                                                "assets/icons/del.png",
                                                height: 2.6.h,
                                                color: Colors.white,
                                              ),
                                            ],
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
                      );
                    })
                  ],
                ),
              ),
              SizedBox(height: 4.h),
              Row(
                children: [
                  text_widget(
                    "New Orders",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  const Spacer(),
                  onPress(
                    ontap: () {
                      Get.find<NavControllerD1>().selectedIndex = 2;
                      // Get.find<NavControllerD1>().selectedIndex=1;
                      Get.find<NavControllerD1>().update();
                    },
                    child: text_widget(
                      "See All",
                      fontSize: 14.8.sp,
                      fontWeight: FontWeight.w600,
                      color: MyColors.primary1,
                      decoration: TextDecoration.underline,
                    ),
                  )
                ],
              ),
              SizedBox(height: 2.5.h),
              textFieldWithPrefixSuffuxIconAndHintText(
                'Search  here...'.tr,

                fillColor: Colors.white,
                isPrefix: true,
                prefixIcon: "assets/icons/s1.png",
                mainTxtColor: Colors.black,
                radius: 30,
                padd: 16,

                bColor: const Color(0xffE5E3E3),
                hintColor: const Color(0xff868686),

                // pColor: MyColors.primary1,
              ),
              SizedBox(height: 3.h),
              StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: FirebaseFirestore.instance
                    .collection("k_orders")
                    .where("restaurantId", isEqualTo: currentUser.id)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final pendingDocs = snapshot.data!.docs.where((doc) {
                    final data = doc.data();
                    final status = OrderFlowService.normalizedStatus(
                      data["status"] ?? data["orderStatus"],
                    );
                    return status == "pending";
                  }).toList()
                    ..sort((a, b) {
                      final aDate =
                          (a.data()["createdAt"] as Timestamp?)?.toDate() ??
                              DateTime.fromMillisecondsSinceEpoch(0);
                      final bDate =
                          (b.data()["createdAt"] as Timestamp?)?.toDate() ??
                              DateTime.fromMillisecondsSinceEpoch(0);
                      return bDate.compareTo(aDate);
                    });

                  if (pendingDocs.isEmpty) {
                    return Padding(
                      padding: EdgeInsets.only(top: 2.h),
                      child: text_widget(
                        "No new orders",
                        fontWeight: FontWeight.w600,
                        fontSize: 17.sp,
                        color: Colors.grey,
                      ),
                    );
                  }

                  return Column(
                    children: pendingDocs.map((doc) {
                      final order = doc.data();
                      final orderId = doc.id;
                      final items =
                          List<Map<String, dynamic>>.from(order["items"] ?? []);
                      final firstItem =
                          items.isNotEmpty ? items.first : <String, dynamic>{};

                      final paymentIcon =
                          (order["paymentMethod"] ?? "").toString().contains(
                                    "cash",
                                  )
                              ? "assets/icons/pcash.png"
                              : "assets/icons/online.png";

                      final total =
                          ((order["total"] ?? 0) as num).toStringAsFixed(2);

                      final createdAt = order["createdAt"];

                      return onPress(
                        ontap: () {
                          Get.to(
                            OrderDetail(orderId: orderId),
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
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: firstItem["imageUrl"] != null
                                        ? Image.network(
                                            firstItem["imageUrl"],
                                            height: 10.h,
                                            width: 10.h,
                                            fit: BoxFit.cover,
                                          )
                                        : Image.asset(
                                            "assets/icons/food1.png",
                                            height: 10.h,
                                            width: 10.h,
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                  SizedBox(width: 3.w),

                                  // TEXT AREA
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // OrderId + Total
                                        Row(
                                          children: [
                                            text_widget(
                                              "#${order["orderId"] ?? orderId}",
                                              fontSize: 15.6.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            const Spacer(),
                                            text_widget(
                                              "\$$total",
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                              color: MyColors.primary1,
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 1.2.h),

                                        // Customer Name + Payment Method
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/icons/dp.png",
                                              height: 2.h,
                                            ),
                                            SizedBox(width: 0.8.w),
                                            text_widget(
                                              order["userName"] ?? "Customer",
                                              fontSize: 13.sp,
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0xff929090),
                                            ),
                                            const Spacer(),
                                            Image.asset(paymentIcon,
                                                height: 2.h),
                                          ],
                                        ),
                                        SizedBox(height: 1.2.h),

                                        // Time Ago
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/icons/time.png",
                                              height: 2.h,
                                            ),
                                            SizedBox(width: 0.8.w),
                                            text_widget(
                                              OrderFlowService.fulfillmentLabel(
                                                order["isDelivery"] ?? true,
                                              ),
                                              fontSize: 13.7.sp,
                                              fontWeight: FontWeight.w600,
                                              color: const Color(0xff929090),
                                            ),
                                            const Spacer(),
                                            text_widget(
                                              "Order ${OrderFlowService.timeAgo(createdAt)}",
                                              fontSize: 13.3.sp,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
