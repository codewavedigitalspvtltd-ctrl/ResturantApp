import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/cart.dart';
import 'package:foodapp/models/order.dart';
import 'package:foodapp/page/home/custoemr/payment_page.dart';
import 'package:foodapp/page/home/custoemr/user_nav.dart';
import 'package:foodapp/services/firestore.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/services/order_flow.dart';
import 'package:foodapp/services/stripe.dart';
import 'package:foodapp/services/transaction_revenue.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/pop.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final TextEditingController addressController = TextEditingController();
  final TextEditingController promoController = TextEditingController();
  final CartController cartController = Get.find<CartController>();

  bool get isDelivery => currentOrderIsDelivery;

  @override
  void initState() {
    super.initState();
    addressController.text = currentUser.address;
  }

  @override
  void dispose() {
    addressController.dispose();
    promoController.dispose();
    super.dispose();
  }

  Future<void> _addNote(String itemId, String? currentNote) async {
    final note = await showAddNoteDialog(
      context,
      initialValue: currentNote,
    );

    if (note != null) {
      cartController.updateNote(itemId, note.trim());
    }
  }

  Future<void> _checkout() async {
    final selectedIsDelivery = currentOrderIsDelivery;

    if (cartController.cart.isEmpty) {
      EasyLoading.showInfo('Your cart is empty.');
      return;
    }

    final firstItem = cartController.cart.first;
    if (firstItem.restaurantId.isEmpty) {
      EasyLoading.showInfo('This item is missing restaurant details.');
      return;
    }

    if (selectedIsDelivery && addressController.text.trim().isEmpty) {
      EasyLoading.showInfo('Please add a delivery address.');
      return;
    }

    final paymentId = await StripeServices().paymentSheet(
      context,
      currentUser.email,
      cartController.grandTotal,
    );

    if (paymentId.isEmpty) {
      EasyLoading.showInfo('Payment failed.');
      return;
    }

    final orderId = DateTime.now().millisecondsSinceEpoch.toString();
    final order = OrderModel(
      orderId: orderId,
      orderStatus: 'pending',
      userId: currentUser.id,
      userName: currentUser.name,
      userEmail: currentUser.email,
      paymentId: paymentId,
      paymentMethod: 'stripe',
      restaurantId: firstItem.restaurantId,
      restaurantName: firstItem.restaurantName,
      subtotal: cartController.subtotal,
      discount: cartController.discount,
      total: cartController.grandTotal,
      address: selectedIsDelivery ? addressController.text.trim() : '',
      isDelivery: selectedIsDelivery,
      location: currentUser.location ?? const GeoPoint(0, 0),
      createdAt: DateTime.now(),
      items: cartController.cart.map((item) {
        return {
          'itemId': item.id,
          'foodId': item.foodId,
          'restaurantId': item.restaurantId,
          'restaurantName': item.restaurantName,
          'name': item.name,
          'imageUrl': item.imageUrl,
          'price': item.price,
          'quantity': item.quantity,
          'total': item.total,
          'addons': item.selectedAddons,
          'time': item.time,
          'description': item.description,
          'note': item.note?.trim() ?? '',
          'isDeal': item.isDeal,
        };
      }).toList(),
    );

    final orderData = order.toMap();
    await FirebaseFirestore.instance
        .collection('k_orders')
        .doc(orderId)
        .set(orderData);
    await TransactionRevenueService.upsertTransactionFromOrder(orderData);

    if (selectedIsDelivery &&
        currentUser.address != addressController.text.trim()) {
      currentUser.address = addressController.text.trim();
      await Get.find<FirestoreServices>().updateUser(currentUser);
    }

    await OrderFlowService.createOrderNotifications(orderData);
    cartController.clearCart();

    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => DonePayment(
        total: order.total,
        method: OrderFlowService.paymentLabel(order.paymentMethod),
        date: order.createdAt,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 14.w,
        leading: Padding(
          padding: const EdgeInsets.only(left: 17.0),
          child: onPress(
            ontap: Get.back,
            child: Image.asset(
              'assets/icons/back.png',
              height: 6.h,
            ),
          ),
        ),
        title: text_widget(
          'Cart',
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 1.5.h),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xffFFF6E5),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isDelivery ? Icons.delivery_dining : Icons.shopping_bag,
                        color: MyColors.primary1,
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: text_widget(
                          isDelivery ? 'Delivery order' : 'Pickup order',
                          fontSize: 14.5.sp,
                          fontWeight: FontWeight.w600,
                          color: MyColors.primary1,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2.5.h),
                GetBuilder<CartController>(
                  builder: (controller) {
                    if (controller.cart.isEmpty) {
                      return Center(child: text_widget('Cart is Empty'));
                    }

                    return Column(
                      children: [
                        ...controller.cart.map((item) {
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
                                padding: const EdgeInsets.all(14.0),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          child: Image.network(
                                            item.imageUrl,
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
                                                  Expanded(
                                                    child: text_widget(
                                                      item.name,
                                                      fontSize: 15.6.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  onPress(
                                                    ontap: () => controller
                                                        .removeItem(item.id),
                                                    child: Icon(
                                                      Remix.close_fill,
                                                      color: MyColors.primary1,
                                                    ),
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
                                                      item.restaurantName,
                                                      fontSize: 13.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: const Color(
                                                        0xff929090,
                                                      ),
                                                    ),
                                                  ),
                                                  onPress(
                                                    ontap: () => _addNote(
                                                      item.id,
                                                      item.note,
                                                    ),
                                                    child: text_widget(
                                                      item.note
                                                                  ?.trim()
                                                                  .isNotEmpty ==
                                                              true
                                                          ? 'Edit Note'
                                                          : 'Add Note',
                                                      fontSize: 13.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: const Color(
                                                        0xffB36618,
                                                      ),
                                                      decoration: TextDecoration
                                                          .underline,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 1.2.h),
                                              Row(
                                                children: [
                                                  text_widget(
                                                    '\$${item.total.toStringAsFixed(2)}',
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight.w600,
                                                    color: MyColors.primary1,
                                                  ),
                                                  const Spacer(),
                                                  _cartCounter(
                                                    itemId: item.id,
                                                    qty: item.quantity,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (item.selectedAddons.isNotEmpty ||
                                        (item.note?.trim().isNotEmpty ??
                                            false)) ...[
                                      SizedBox(height: 1.h),
                                      const Divider(thickness: 0.7),
                                      SizedBox(height: 1.h),
                                      if (item.selectedAddons.isNotEmpty)
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            text_widget(
                                              'Add-ons:',
                                              fontSize: 15.sp,
                                            ),
                                            SizedBox(height: 0.5.h),
                                            ...item.selectedAddons.map((addon) {
                                              return text_widget(
                                                "${addon['name']} (+\$${addon['price']})",
                                                fontSize: 14.sp,
                                                color: Colors.grey,
                                              );
                                            }),
                                          ],
                                        ),
                                      if (item.note?.trim().isNotEmpty ??
                                          false) ...[
                                        SizedBox(height: 1.h),
                                        text_widget(
                                          'Note: ${item.note!.trim()}',
                                          fontSize: 14.sp,
                                          color: const Color(0xff858992),
                                        ),
                                      ],
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                      ],
                    );
                  },
                ),
                SizedBox(height: 3.h),
                if (isDelivery)
                  TextField(
                    maxLines: 4,
                    controller: addressController,
                    decoration: InputDecoration(
                      hintText: 'Delivery Address',
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xffE6E6E6)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: MyColors.primary1),
                      ),
                    ),
                  )
                else
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xffE6E6E6)),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: text_widget(
                      'Pickup selected. The restaurant will see this order as pickup and no delivery address is required.',
                      fontSize: 14.sp,
                      color: const Color(0xff858992),
                    ),
                  ),
                SizedBox(height: 3.h),
                TextField(
                  controller: promoController,
                  decoration: InputDecoration(
                    hintText: 'Promo Code',
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xffE6E6E6)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: MyColors.primary1),
                    ),
                    suffixIcon: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 6.0,
                        horizontal: 6,
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          EasyLoading.showInfo(
                            'Promo code support is not configured yet.',
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 13,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text('Apply'),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 3.h),
                GetBuilder<CartController>(
                  builder: (controller) => Row(
                    children: [
                      text_widget(
                        'Subtotal',
                        fontSize: 14.sp,
                        color: const Color(0xff868686),
                      ),
                      const Spacer(),
                      text_widget(
                        '\$${controller.subtotal.toStringAsFixed(2)}',
                        fontSize: 15.sp,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 1.h),
                const Divider(thickness: 0.4),
                SizedBox(height: 1.h),
                GetBuilder<CartController>(
                  builder: (controller) => Row(
                    children: [
                      text_widget(
                        'Discount',
                        fontSize: 14.sp,
                        color: const Color(0xff868686),
                      ),
                      const Spacer(),
                      text_widget(
                        '\$${controller.discount.toStringAsFixed(2)}',
                        fontSize: 15.sp,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 1.h),
                const Divider(thickness: 0.4),
                SizedBox(height: 1.h),
                GetBuilder<CartController>(
                  builder: (controller) => Row(
                    children: [
                      text_widget(
                        'Total',
                        fontSize: 15.sp,
                        color: Colors.grey.shade600,
                      ),
                      const Spacer(),
                      text_widget(
                        '\$${controller.grandTotal.toStringAsFixed(2)}',
                        fontSize: 15.sp,
                        color: MyColors.primary1,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 6.h),
                gradientButton(
                  isDelivery ? 'Checkout' : 'Pay & Place Pickup Order',
                  font: 15,
                  txtColor: MyColors.white,
                  ontap: _checkout,
                  width: 90,
                  height: 5.6,
                  radius: BorderRadius.circular(16.0),
                  isColor: true,
                  isGrediant: false,
                  clr: MyColors.primary,
                ),
                SizedBox(height: 2.h),
                gradientButton(
                  'Add More Items',
                  font: 15,
                  txtColor: MyColors.white,
                  ontap: () => Get.offAll(const BottomNavUser()),
                  width: 90,
                  height: 5.6,
                  radius: BorderRadius.circular(16.0),
                  isColor: true,
                  isGrediant: false,
                  clr: MyColors.primary1,
                ),
                SizedBox(height: 11.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _cartCounter({
    required String itemId,
    required int qty,
  }) {
    int count = qty;

    return StatefulBuilder(
      builder: (context, smallSetState) {
        void updateQty(int newQty) {
          count = newQty;
          smallSetState(() {});
          cartController.updateQuantity(itemId, newQty);
          setState(() {});
        }

        return Row(
          children: [
            InkWell(
              onTap: () {
                if (count > 1) updateQty(count - 1);
              },
              child: Container(
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.orange, width: 2),
                ),
                child: const Icon(
                  Icons.remove,
                  color: Colors.orange,
                  size: 18,
                ),
              ),
            ),
            const SizedBox(width: 15),
            Text(
              count.toString().padLeft(2, '0'),
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 15),
            InkWell(
              onTap: () => updateQty(count + 1),
              child: Container(
                width: 25,
                height: 25,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.4),
                      blurRadius: 12,
                      spreadRadius: 2,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
