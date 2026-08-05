import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/resturant/order_detail.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/services/order_flow.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../widgets/txt_field.dart';

class AllOrdersRes extends StatefulWidget {
  const AllOrdersRes({super.key});

  @override
  State<AllOrdersRes> createState() => _AllOrdersResState();
}

class _AllOrdersResState extends State<AllOrdersRes> {
  int selectedIndex = 0;
  String searchQuery = '';
  final TextEditingController searchController = TextEditingController();

  Stream<QuerySnapshot<Map<String, dynamic>>> ordersStream() {
    return FirebaseFirestore.instance
        .collection('k_orders')
        .where('restaurantId', isEqualTo: currentUser.id)
        .snapshots();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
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
            child: Image.asset('assets/icons/back.png', height: 6.h),
          ),
        ),
        title: text_widget(
          'Orders',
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
              Row(
                children: [
                  Expanded(
                    child: gradientButton(
                      'Ongoing',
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
                      'Previous',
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
              if (selectedIndex == 1) ...[
                SizedBox(height: 3.h),
                textFieldWithPrefixSuffuxIconAndHintText(
                  'Search here...',
                  controller: searchController,
                  fillColor: Colors.white,
                  isPrefix: true,
                  prefixIcon: 'assets/icons/s1.png',
                  mainTxtColor: Colors.black,
                  radius: 30,
                  padd: 16,
                  bColor: const Color(0xffE5E3E3),
                  hintColor: const Color(0xff868686),
                  ontap: (value) {
                    setState(() => searchQuery = value.trim().toLowerCase());
                  },
                ),
              ],
              SizedBox(height: 3.h),
              Expanded(
                child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  stream: ordersStream(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    var docs = [...snapshot.data!.docs]
                      ..sort((a, b) {
                        final aDate =
                            (a.data()['createdAt'] as Timestamp?)?.toDate() ??
                                DateTime.fromMillisecondsSinceEpoch(0);
                        final bDate =
                            (b.data()['createdAt'] as Timestamp?)?.toDate() ??
                                DateTime.fromMillisecondsSinceEpoch(0);
                        return bDate.compareTo(aDate);
                      });

                    docs = docs.where((doc) {
                      final data = doc.data();
                      final status = OrderFlowService.normalizedStatus(
                        data['status'] ?? data['orderStatus'],
                      );
                      final matchesTab = selectedIndex == 0
                          ? OrderFlowService.isOngoing(status)
                          : !OrderFlowService.isOngoing(status);
                      if (!matchesTab) return false;

                      if (selectedIndex == 0 || searchQuery.isEmpty) return true;
                      final orderId =
                          (data['orderId'] ?? doc.id).toString().toLowerCase();
                      final userName =
                          (data['userName'] ?? '').toString().toLowerCase();
                      return orderId.contains(searchQuery) ||
                          userName.contains(searchQuery);
                    }).toList();

                    if (docs.isEmpty) {
                      return Center(
                        child: text_widget(
                          'No orders found',
                          fontSize: 17.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: docs.length,
                      padding: EdgeInsets.zero,
                      itemBuilder: (_, index) {
                        final doc = docs[index];
                        final order = doc.data();
                        final items =
                            List<Map<String, dynamic>>.from(order['items'] ?? []);
                        final firstItem =
                            items.isNotEmpty ? items.first : <String, dynamic>{};
                        final status = OrderFlowService.normalizedStatus(
                          order['status'] ?? order['orderStatus'],
                        );
                        final isDelivery =
                            OrderFlowService.resolveIsDelivery(order);

                        return onPress(
                          ontap: () {
                            Get.to(OrderDetail(orderId: doc.id));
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
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: firstItem['imageUrl'] != null
                                          ? Image.network(
                                              firstItem['imageUrl'],
                                              height: 10.h,
                                              width: 10.h,
                                              fit: BoxFit.cover,
                                            )
                                          : Image.asset(
                                              'assets/icons/food1.png',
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
                                          Row(
                                            children: [
                                              text_widget(
                                                "#${order['orderId'] ?? doc.id}",
                                                fontSize: 15.6.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                              const Spacer(),
                                              text_widget(
                                                "\$${((order['total'] ?? 0) as num).toStringAsFixed(2)}",
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w600,
                                                color: MyColors.primary1,
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 1.2.h),
                                          Row(
                                            children: [
                                              Image.asset(
                                                'assets/icons/dp.png',
                                                height: 2.h,
                                              ),
                                              SizedBox(width: 0.8.w),
                                              Expanded(
                                                child: text_widget(
                                                  order['userName']?.toString() ??
                                                      'Customer',
                                                  fontSize: 13.sp,
                                                  color:
                                                      const Color(0xff929090),
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 1.2.h),
                                          Row(
                                            children: [
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 10,
                                                  vertical: 6,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: OrderFlowService
                                                      .statusColor(status)
                                                      .withOpacity(0.12),
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                ),
                                                child: text_widget(
                                                  OrderFlowService.statusLabel(
                                                    status,
                                                    isDelivery: isDelivery,
                                                  ),
                                                  fontSize: 12.5.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color: OrderFlowService
                                                      .statusColor(status),
                                                ),
                                              ),
                                              SizedBox(width: 2.w),
                                              text_widget(
                                                OrderFlowService
                                                    .fulfillmentLabel(
                                                  isDelivery,
                                                ),
                                                fontSize: 12.5.sp,
                                                fontWeight: FontWeight.w600,
                                                color: const Color(0xff929090),
                                              ),
                                              const Spacer(),
                                              text_widget(
                                                OrderFlowService.timeAgo(
                                                  order['createdAt'],
                                                ),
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
}
