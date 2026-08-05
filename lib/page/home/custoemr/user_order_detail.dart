import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/cart.dart';
import 'package:foodapp/models/cart.dart';
import 'package:foodapp/page/home/custoemr/all_reviews.dart';
import 'package:foodapp/page/home/custoemr/user_order_detail_view.dart';
import 'package:foodapp/page/home/custoemr/write_review.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/services/order_flow.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class UserOrderDetail extends StatefulWidget {
  final String orderId;
  final Map<String, dynamic> orderData;

  const UserOrderDetail({
    super.key,
    required this.orderId,
    required this.orderData,
  });

  @override
  State<UserOrderDetail> createState() => _UserOrderDetailState();
}

class _UserOrderDetailState extends State<UserOrderDetail> {
  final CartController cartController = Get.find<CartController>();

  Future<void> _orderAgain(List<Map<String, dynamic>> items) async {
    cartController.clearCart();

    for (final item in items) {
      await cartController.addToCart(
        CartItemModel(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          foodId: item['foodId']?.toString() ?? '',
          restaurantId: item['restaurantId']?.toString() ?? '',
          name: item['name']?.toString() ?? 'Item',
          restaurantName: item['restaurantName']?.toString() ?? 'Restaurant',
          imageUrl: item['imageUrl']?.toString() ?? '',
          time: item['time']?.toString() ?? '',
          description: item['description']?.toString() ?? '',
          price: ((item['price'] ?? 0) as num).toDouble(),
          quantity: item['quantity'] ?? 1,
          selectedAddons:
              List<Map<String, dynamic>>.from(item['addons'] ?? const []),
          isDeal: item['isDeal'] ?? false,
          note: item['note']?.toString(),
        ),
      );
    }

    EasyLoading.showSuccess('Items added back to cart.');
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('k_orders')
          .doc(widget.orderId)
          .snapshots(),
      builder: (context, snapshot) {
        final data = snapshot.data?.data() ?? widget.orderData;
        final items = List<Map<String, dynamic>>.from(data['items'] ?? []);
        final createdAt = (data['createdAt'] as Timestamp?)?.toDate();
        final total = ((data['total'] ?? 0) as num).toDouble();
        final isDelivery = OrderFlowService.resolveIsDelivery(data);
        final status = OrderFlowService.normalizedStatus(
          data['status'] ?? data['orderStatus'],
        );
        final isDelivered = status == 'delivered';
        final isReviewed = data['isReviewed'] == true;

        return Scaffold(
          backgroundColor: Colors.white,
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
          floatingActionButton: isDelivered
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    gradientButton(
                      isReviewed ? 'Review Added' : 'Add Review',
                      font: 15,
                      txtColor: MyColors.white,
                      ontap: isReviewed
                          ? () {}
                          : () {
                              Get.to(
                                () => WriteReviewsPage(
                                  orderId: widget.orderId,
                                  restaurantId:
                                      data['restaurantId']?.toString() ?? '',
                                  userId: currentUser.id,
                                  restaurantName:
                                      data['restaurantName']?.toString() ?? '',
                                ),
                              );
                            },
                      width: 90,
                      height: 5.6,
                      radius: BorderRadius.circular(16.0),
                      isColor: true,
                      clr: isReviewed
                          ? const Color(0xff929090)
                          : MyColors.primary,
                      isGrediant: false,
                    ),
                    SizedBox(height: 2.h),
                    gradientButton(
                      'Order Again',
                      font: 15,
                      txtColor: MyColors.white,
                      ontap: () => _orderAgain(items),
                      width: 90,
                      height: 5.6,
                      radius: BorderRadius.circular(16.0),
                      isColor: true,
                      clr: MyColors.primary1,
                      isGrediant: false,
                    ),
                  ],
                )
              : null,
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
              'Order Details',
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
                                Image.asset('assets/icons/res1.png',
                                    height: 3.6.h),
                                SizedBox(width: 2.w),
                                Expanded(
                                  child: text_widget(
                                    data['restaurantName']?.toString() ??
                                        'Restaurant',
                                    fontSize: 14.5.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                text_widget(
                                  OrderFlowService.fulfillmentLabel(
                                    isDelivery,
                                  ),
                                  fontSize: 13.sp,
                                  color: const Color(0xffB36618),
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            ),
                            SizedBox(height: 1.h),
                            onPress(
                              ontap: () {
                                Get.to(
                                  () => ReviewsPage(
                                    restaurantId:
                                        data['restaurantId']?.toString(),
                                  ),
                                );
                              },
                              child: text_widget(
                                'See Reviews',
                                fontSize: 13.sp,
                                color: MyColors.primary1,
                                decoration: TextDecoration.underline,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        text_widget(
                          "#${data['orderId'] ?? widget.orderId}",
                          fontWeight: FontWeight.w600,
                          color: MyColors.primary,
                        ),
                        const Spacer(),
                        text_widget(
                          '\$${total.toStringAsFixed(2)}',
                          fontWeight: FontWeight.w600,
                          color: MyColors.primary1,
                        ),
                      ],
                    ),
                    SizedBox(height: 1.h),
                    Row(
                      children: [
                        text_widget(
                          OrderFlowService.timeAgo(createdAt),
                          fontSize: 13.5.sp,
                          fontWeight: FontWeight.w400,
                        ),
                        const Spacer(),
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
                      ],
                    ),
                    SizedBox(height: 1.5.h),
                    text_widget(
                      isDelivery
                          ? data['address']?.toString().isNotEmpty == true
                              ? data['address'].toString()
                              : 'No delivery address saved'
                          : 'Pickup from ${data['restaurantName'] ?? 'restaurant'}',
                      fontSize: 13.5.sp,
                      color: const Color(0xff858992),
                    ),
                    SizedBox(height: 3.h),
                    ...items.map((item) {
                      return onPress(
                        ontap: () {
                          Get.to(
                            () => UserOrderDetailView(
                              item: item,
                              orderTime: createdAt,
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
                                          item['name']?.toString() ?? 'Item',
                                          fontSize: 15.6.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        SizedBox(height: 1.2.h),
                                        text_widget(
                                          "Qty ${item['quantity'] ?? 1}",
                                          fontSize: 13.5.sp,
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
          ),
        );
      },
    );
  }
}
