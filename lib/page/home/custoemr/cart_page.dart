import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/cart.dart';
import 'package:foodapp/models/order.dart';
import 'package:foodapp/page/home/custoemr/payment_page.dart';
import 'package:foodapp/page/home/custoemr/user_fodd_Detail.dart';
import 'package:foodapp/page/home/custoemr/user_nav.dart';
import 'package:foodapp/page/home/resturant/resturant_nav.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/services/stripe.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/pop.dart';
import 'package:foodapp/widgets/txt_field.dart';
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
  final addressController = TextEditingController();
  final CartController cartController = Get.find<CartController>();
  double get total {
    double addonTotal = 0;
    double price = 0.0;
    int quantity = 0;
    List<Map<String, dynamic>> selectedAddons = [];
    for (var a in selectedAddons) {
      addonTotal += (a["price"] as num).toDouble();
    }

    return (price + addonTotal) * quantity;
  }

  @override
  void initState() {
    super.initState();
    addressController.text = currentUser.address ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: const Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // SizedBox(height: 5.h),
        ],
      ),
      appBar: AppBar(
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 14.w,
        leading: Padding(
          padding: const EdgeInsets.only(left: 17.0),
          child: onPress(
              ontap: () {
                Get.back();
              },
              child: Image.asset(
                "assets/icons/back.png",
                height: 6.h,
              )),
        ),
        title: text_widget(
          "Cart",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 1.5.h),

              Obx(() {
                if (cartController.cart.isEmpty) {
                  return Center(child: text_widget("Cart is Empty"));
                }

                return Column(
                  children: cartController.cart.map((item) {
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
                                  Image.network(item.imageUrl, height: 10.h),
                                  SizedBox(width: 3.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            text_widget(item.name,
                                                fontSize: 15.6.sp,
                                                fontWeight: FontWeight.w600),
                                            const Spacer(),
                                            onPress(
                                              ontap: () => cartController
                                                  .removeItem(item.id),
                                              child: Icon(Remix.close_fill,
                                                  color: MyColors.primary1),
                                            )
                                          ],
                                        ),
                                        SizedBox(height: 1.2.h),

                                        /// Restaurant
                                        Row(
                                          children: [
                                            Image.asset("assets/icons/res1.png",
                                                height: 2.h),
                                            SizedBox(width: 0.8.w),
                                            text_widget(item.restaurantName,
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w600,
                                                color: const Color(0xff929090)),
                                            const Spacer(),
                                            onPress(
                                              ontap: () {
                                                // Add note dialog
                                              },
                                              child: text_widget(
                                                "Add Note",
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w600,
                                                color: const Color(0xffB36618),
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                            ),
                                          ],
                                        ),

                                        SizedBox(height: 1.2.h),

                                        /// Price + Counter
                                        Row(
                                          children: [
                                            text_widget(
                                              "\$${item.total.toStringAsFixed(2)}",
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                              color: MyColors.primary1,
                                            ),
                                            const Spacer(),

                                            /// Counter
                                            cartCounter(
                                              itemId: item.id,
                                              qty: item.quantity,
                                              isSmall: true,
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              if (item.selectedAddons.isNotEmpty) ...[
                                SizedBox(height: 1.h),
                                const Divider(thickness: 0.7),
                                SizedBox(height: 1.h),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    text_widget("Add-ons:", fontSize: 15.sp),
                                    SizedBox(height: 0.5.h),
                                    ...item.selectedAddons.map((a) {
                                      return text_widget(
                                        "${a['name']} (+\$${a['price']})",
                                        fontSize: 14.sp,
                                        color: Colors.grey,
                                      );
                                    }),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              }), //  SizedBox(height: 2.h),
              SizedBox(height: 3.h),
              TextField(
                maxLines: 4,
                controller: addressController,
                decoration: InputDecoration(
                  hintText: "Delivery Address",
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(
                        color: Color(0xffE6E6E6),
                      )),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: MyColors.primary1,
                      )),
                ),
              ),
              SizedBox(height: 3.h),
              TextField(
                decoration: InputDecoration(
                  hintText: "Promo Code",
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(
                        color: Color(0xffE6E6E6),
                      )),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: MyColors.primary1,
                      )),
                  suffixIcon: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 6.0, horizontal: 6),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text("Apply"),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 3.h),
              Row(
                children: [
                  text_widget(
                    "Subtotal",
                    fontSize: 14.sp,
                    color: const Color(0xff868686),
                  ),
                  const Spacer(),
                  text_widget(
                    "\$${cartController.subtotal.toStringAsFixed(2)}",
                    fontSize: 15.sp,
                  )
                ],
              ),
              SizedBox(height: 1.h),
              const Divider(thickness: 0.4),
              SizedBox(height: 1.h),

              Row(
                children: [
                  text_widget(
                    "Discount",
                    fontSize: 14.sp,
                    color: const Color(0xff868686),
                  ),
                  const Spacer(),
                  text_widget(
                    "\$${cartController.discount.toStringAsFixed(2)}",
                    fontSize: 15.sp,
                  )
                ],
              ),
              SizedBox(height: 1.h),
              const Divider(thickness: 0.4),
              SizedBox(height: 1.h),

              Row(
                children: [
                  text_widget("Total",
                      fontSize: 15.sp, color: Colors.grey.shade600),
                  const Spacer(),
                  text_widget(
                    "\$${cartController.grandTotal.toStringAsFixed(2)}",
                    fontSize: 15.sp,
                    color: MyColors.primary1,
                    fontWeight: FontWeight.w600,
                  )
                ],
              ),
              SizedBox(height: 6.h),
              gradientButton(
                "Checkout",
                font: 15,
                txtColor: MyColors.white,
                ontap: () async {
                  String paymentId = await StripeServices().paymentSheet(
                      context, currentUser.email, cartController.grandTotal);

                  if (paymentId != "") {
                    /// --------------------------
                    /// 🔥 CREATE ORDER MODEL
                    /// --------------------------
                    final orderId =
                        DateTime.now().millisecondsSinceEpoch.toString();

                    final order = OrderModel(
                      orderId: orderId, orderStatus: 'pending',
                      userId: currentUser.id,
                      userName: currentUser.name,
                      userEmail: currentUser.email,
                      paymentId: paymentId,
                      paymentMethod: "Card",
                      subtotal: cartController.subtotal,
                      discount: cartController.discount,
                      total: cartController.grandTotal,
                      address: addressController.text.trim(),
                      isDelivery: true, // USER ORDER IS DELIVERY BY DEFAULT
                      location: currentUser.location ?? const GeoPoint(0, 0),
                      createdAt: DateTime.now(),
                      items: cartController.cart.map((item) {
                        return {
                          "itemId": item.id,
                          "foodId": item.foodId,
                          "name": item.name,
                          "restaurantName": item.restaurantName,
                          "imageUrl": item.imageUrl,
                          "price": item.price,
                          "quantity": item.quantity,
                          "total": item.total,
                          "addons": item.selectedAddons,
                        };
                      }).toList(),
                    );

                    /// --------------------------
                    /// 🔥 SAVE ORDER IN FIRESTORE
                    /// --------------------------
                    await FirebaseFirestore.instance
                        .collection("k_orders")
                        .doc(orderId)
                        .set(order.toMap());

                    /// --------------------------
                    /// 🔥 CLEAR CART
                    /// --------------------------
                    cartController.clearCart();

                    /// --------------------------
                    /// 🔥 SHOW PAYMENT SUCCESS POPUP
                    /// --------------------------
                    showDialog(
                      context: context,
                      builder: (_) => DonePayment(
                        total: order.total,
                        method: order.paymentMethod,
                        date: order.createdAt,
                      ),
                    );
                  } else {
                    EasyLoading.showInfo('Payment Failed.');
                  }
                },
                width: 90,
                height: 5.6,
                radius: BorderRadius.circular(16.0),
                isColor: true,
                isGrediant: false,
                clr: MyColors.primary,
              ),
              SizedBox(height: 2.h),
              gradientButton(
                "Add More Items",
                font: 15,
                txtColor: MyColors.white,
                ontap: () {
                  Get.offAll(const BottomNavUser());
                },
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
    );
  }

  Widget cartCounter({
    required String itemId,
    required int qty,
    bool isSmall = true,
  }) {
    int count = qty;
    final size = isSmall ? 25.0 : 35.0;
    final iconSize = isSmall ? 18.0 : 22.0;

    return StatefulBuilder(
      builder: (context, smallSetState) {
        void updateQty(int newQty) {
          count = newQty;

          // Update only small widget UI
          smallSetState(() {});

          // Update actual cart controller
          cartController.updateQuantity(itemId, newQty);

          // IMPORTANT: Rebuild WHOLE page (subtotal, total, item totals)
          setState(() {});
        }

        return Row(
          children: [
            // Minus
            InkWell(
              onTap: () {
                if (count > 1) updateQty(count - 1);
              },
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.orange, width: 2),
                ),
                child: Icon(Icons.remove, color: Colors.orange, size: iconSize),
              ),
            ),

            SizedBox(width: isSmall ? 15 : 25),

            // Text
            Text(
              count.toString().padLeft(2, '0'),
              style: TextStyle(
                fontSize: isSmall ? 16.sp : 17.sp,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(width: isSmall ? 15 : 25),

            // Plus
            InkWell(
              onTap: () => updateQty(count + 1),
              child: Container(
                width: size,
                height: size,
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
                child: Icon(Icons.add, color: Colors.white, size: iconSize),
              ),
            ),
          ],
        );
      },
    );
  }
}
