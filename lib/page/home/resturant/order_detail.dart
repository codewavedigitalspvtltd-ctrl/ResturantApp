import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/services/order_flow.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class OrderDetail extends StatelessWidget {
  final String orderId;

  const OrderDetail({
    super.key,
    required this.orderId,
  });

  Future<void> _handlePrimaryAction(
    BuildContext context,
    Map<String, dynamic> order,
  ) async {
    final isDelivery = OrderFlowService.resolveIsDelivery(order);
    final nextStatus = OrderFlowService.nextPrimaryStatus(
      order['status'] ?? order['orderStatus'],
      isDelivery: isDelivery,
    );

    if (nextStatus == null) return;

    EasyLoading.show();
    await OrderFlowService.updateOrderStatus(
      orderId: orderId,
      newStatus: nextStatus,
    );
    EasyLoading.dismiss();
  }

  Future<void> _cancelOrder() async {
    EasyLoading.show();
    await OrderFlowService.updateOrderStatus(
      orderId: orderId,
      newStatus: 'cancelled',
    );
    EasyLoading.dismiss();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('k_orders')
          .doc(orderId)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final order = snapshot.data!.data() ?? <String, dynamic>{};
        final items = List<Map<String, dynamic>>.from(order['items'] ?? []);
        final status = OrderFlowService.normalizedStatus(
          order['status'] ?? order['orderStatus'],
        );
        final isDelivery = OrderFlowService.resolveIsDelivery(order);
        final isTerminal = OrderFlowService.isTerminalStatus(status);

        return Scaffold(
          backgroundColor: Colors.white,
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          floatingActionButton: isTerminal
              ? gradientButton(
                  OrderFlowService.statusLabel(
                    status,
                    isDelivery: isDelivery,
                  ),
                  font: 15,
                  txtColor: Colors.white,
                  ontap: () {},
                  width: 70,
                  height: 5.6,
                  radius: BorderRadius.circular(16),
                  isColor: true,
                  isGrediant: false,
                  clr: OrderFlowService.statusColor(status),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    gradientButton(
                      OrderFlowService.primaryActionLabel(
                        status,
                        isDelivery: isDelivery,
                      ),
                      font: 15,
                      txtColor: Colors.white,
                      ontap: () => _handlePrimaryAction(context, order),
                      width: 90,
                      height: 5.6,
                      radius: BorderRadius.circular(16),
                      isColor: true,
                      isGrediant: false,
                      clr: MyColors.primary1,
                    ),
                    if (status == 'pending' || status == 'accepted') ...[
                      SizedBox(height: 2.h),
                      gradientButton(
                        'Cancel Order',
                        font: 15,
                        txtColor: Colors.white,
                        ontap: _cancelOrder,
                        width: 90,
                        height: 5.6,
                        radius: BorderRadius.circular(16),
                        isColor: true,
                        isGrediant: false,
                        clr: MyColors.primary,
                      ),
                    ],
                  ],
                ),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leadingWidth: 14.w,
            leading: Padding(
              padding: const EdgeInsets.only(left: 17),
              child: onPress(
                ontap: () => Get.back(),
                child: Image.asset('assets/icons/back.png', height: 6.h),
              ),
            ),
            title: text_widget(
              'Order Details',
              fontSize: 19.6.sp,
              fontWeight: FontWeight.w600,
            ),
            centerTitle: true,
          ),
          body: SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 2.h),
                  Row(
                    children: [
                      text_widget(
                        "#${order['orderId'] ?? orderId}",
                        fontWeight: FontWeight.w600,
                        color: MyColors.primary,
                      ),
                      const Spacer(),
                      text_widget(
                        "\$${((order['total'] ?? 0) as num).toStringAsFixed(2)}",
                        fontWeight: FontWeight.w600,
                        color: MyColors.primary1,
                      ),
                    ],
                  ),
                  SizedBox(height: 1.h),
                  Row(
                    children: [
                      text_widget(
                        OrderFlowService.timeAgo(order['createdAt']),
                        fontSize: 13.5.sp,
                      ),
                      const Spacer(),
                      text_widget(
                        order['userName']?.toString() ?? 'Customer',
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff929090),
                      ),
                    ],
                  ),
                  SizedBox(height: 1.5.h),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: OrderFlowService.statusColor(status)
                          .withOpacity(0.12),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: text_widget(
                      OrderFlowService.statusLabel(
                        status,
                        isDelivery: isDelivery,
                      ),
                      fontSize: 12.5.sp,
                      fontWeight: FontWeight.w600,
                      color: OrderFlowService.statusColor(status),
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xffFFF1CA),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        text_widget(
                          OrderFlowService.fulfillmentLabel(isDelivery),
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: MyColors.primary1,
                        ),
                        SizedBox(height: 0.6.h),
                        text_widget(
                          isDelivery
                              ? (order['address']?.toString().isNotEmpty == true
                                  ? order['address'].toString()
                                  : 'No delivery address saved')
                              : 'Customer will pick this order up from the restaurant.',
                          fontSize: 13.sp,
                          color: const Color(0xff858992),
                        ),
                        SizedBox(height: 0.8.h),
                        text_widget(
                          OrderFlowService.paymentLabel(
                            order['paymentMethod']?.toString() ?? 'stripe',
                          ),
                          fontSize: 13.sp,
                          color: const Color(0xff858992),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 3.h),
                  ...items.map((item) {
                    final addons =
                        List<Map<String, dynamic>>.from(item['addons'] ?? []);
                    return Padding(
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
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: item['imageUrl'] != null
                                        ? Image.network(
                                            item['imageUrl'],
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
                                        text_widget(
                                          item['name']?.toString() ?? 'Food Item',
                                          fontSize: 15.6.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        SizedBox(height: 1.2.h),
                                        text_widget(
                                          'Qty ${item['quantity'] ?? 1}',
                                          fontSize: 13.sp,
                                          color: const Color(0xff929090),
                                        ),
                                        SizedBox(height: 1.2.h),
                                        text_widget(
                                          "\$${(((item['total'] ?? 0) as num).toDouble()).toStringAsFixed(2)}",
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          color: MyColors.primary1,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              if (addons.isNotEmpty ||
                                  (item['note']?.toString().trim().isNotEmpty ??
                                      false)) ...[
                                SizedBox(height: 1.h),
                                const Divider(thickness: 0.7),
                                SizedBox(height: 1.h),
                                if (addons.isNotEmpty)
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      text_widget(
                                        'Add-ons',
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      SizedBox(height: 0.6.h),
                                      ...addons.map((addon) {
                                        return text_widget(
                                          "${addon['name']} (+\$${addon['price']})",
                                          fontSize: 13.sp,
                                          color: const Color(0xff858992),
                                        );
                                      }),
                                    ],
                                  ),
                                if (item['note']?.toString().trim().isNotEmpty ??
                                    false) ...[
                                  SizedBox(height: 0.8.h),
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: text_widget(
                                      'Note: ${item['note']}',
                                      fontSize: 13.sp,
                                      color: const Color(0xff858992),
                                    ),
                                  ),
                                ],
                              ],
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                  SizedBox(height: 12.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
