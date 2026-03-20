import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/custoemr/user_order_detail.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/services/order_flow.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../widgets/txt_field.dart';

class UserAllOrders extends StatefulWidget {
  const UserAllOrders({super.key});

  @override
  State<UserAllOrders> createState() => _UserAllOrdersState();
}

class _UserAllOrdersState extends State<UserAllOrders> {
  int selectedIndex = 0;
  final TextEditingController searchController = TextEditingController();
  String searchQuery = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getOrdersStream() {
    return FirebaseFirestore.instance
        .collection('k_orders')
        .where('userId', isEqualTo: currentUser.id)
        .snapshots();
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
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: getOrdersStream(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final docs = [...snapshot.data!.docs]
              ..sort((a, b) {
                final aDate = (a.data()['createdAt'] as Timestamp?)?.toDate() ??
                    DateTime.fromMillisecondsSinceEpoch(0);
                final bDate = (b.data()['createdAt'] as Timestamp?)?.toDate() ??
                    DateTime.fromMillisecondsSinceEpoch(0);
                return bDate.compareTo(aDate);
              });

            final filtered = docs.where((doc) {
              final data = doc.data();
              final status = OrderFlowService.normalizedStatus(
                data['status'] ?? data['orderStatus'],
              );
              final matchesTab = selectedIndex == 0
                  ? OrderFlowService.isOngoing(status)
                  : !OrderFlowService.isOngoing(status);

              if (!matchesTab) return false;
              if (selectedIndex == 0 || searchQuery.trim().isEmpty) return true;

              final query = searchQuery.trim().toLowerCase();
              final restaurantName =
                  (data['restaurantName'] ?? '').toString().toLowerCase();
              final orderId =
                  (data['orderId'] ?? doc.id).toString().toLowerCase();
              return restaurantName.contains(query) || orderId.contains(query);
            }).toList();

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                            'Previous',
                            font: 15,
                            txtColor: const Color(0xffFFB823),
                            ontap: () => setState(() => selectedIndex = 1),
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
                    if (selectedIndex == 1)
                      textFieldWithPrefixSuffuxIconAndHintText(
                        'Search here...',
                        controller: searchController,
                        prefixIcon: 'assets/icons/s1.png',
                        isPrefix: true,
                        fillColor: Colors.white,
                        radius: 30,
                        hintColor: const Color(0xff868686),
                        mainTxtColor: Colors.black,
                        padd: 16,
                        ontap: (value) {
                          setState(() => searchQuery = value);
                        },
                      ),
                    SizedBox(height: 3.h),
                    if (filtered.isEmpty)
                      Padding(
                        padding: EdgeInsets.only(top: 8.h),
                        child: Center(
                          child: text_widget(
                            'No orders found',
                            fontSize: 16.sp,
                            color: const Color(0xff868686),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ...filtered.map((doc) {
                      final data = doc.data();
                      final items =
                          List<Map<String, dynamic>>.from(data['items'] ?? []);
                      final firstItem =
                          items.isNotEmpty ? items.first : <String, dynamic>{};
                      final status = OrderFlowService.normalizedStatus(
                        data['status'] ?? data['orderStatus'],
                      );
                      final createdAt =
                          (data['createdAt'] as Timestamp?)?.toDate();

                      return onPress(
                        ontap: () {
                          Get.to(
                            () => UserOrderDetail(
                              orderId:
                                  (data['orderId'] ?? doc.id).toString(),
                              orderData: {
                                ...data,
                                'orderId': data['orderId'] ?? doc.id,
                              },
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
                                              "#${data['orderId'] ?? doc.id}",
                                              fontSize: 15.6.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            const Spacer(),
                                            text_widget(
                                              "\$${((data['total'] ?? 0) as num).toStringAsFixed(2)}",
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
                                              'assets/icons/res1.png',
                                              height: 2.h,
                                            ),
                                            SizedBox(width: 0.8.w),
                                            Expanded(
                                              child: text_widget(
                                                (data['restaurantName'] ??
                                                        firstItem[
                                                            'restaurantName'] ??
                                                        'Restaurant')
                                                    .toString(),
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w600,
                                                color:
                                                    const Color(0xff929090),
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
                                                color:
                                                    OrderFlowService.statusColor(
                                                  status,
                                                ).withOpacity(0.12),
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                              ),
                                              child: text_widget(
                                                OrderFlowService.statusLabel(
                                                  status,
                                                  isDelivery:
                                                      data['isDelivery'] ??
                                                          true,
                                                ),
                                                fontSize: 12.5.sp,
                                                fontWeight: FontWeight.w600,
                                                color: OrderFlowService
                                                    .statusColor(status),
                                              ),
                                            ),
                                            const Spacer(),
                                            text_widget(
                                              OrderFlowService.timeAgo(
                                                createdAt,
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
                    }),
                    SizedBox(height: 12.h),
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
