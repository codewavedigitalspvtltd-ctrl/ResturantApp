import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/cart.dart';
import 'package:foodapp/models/cart.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class DealDetailView extends StatefulWidget {
  final String dealId;

  const DealDetailView({
    super.key,
    required this.dealId,
  });

  @override
  State<DealDetailView> createState() => _DealDetailViewState();
}

class _DealDetailViewState extends State<DealDetailView> {
  final CartController cartController = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('deals')
            .doc(widget.dealId)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.data() as Map<String, dynamic>;

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔹 App Bar
                  SizedBox(height: 1.h),
                  Row(
                    children: [
                      onPress(
                        ontap: () => Get.back(),
                        child:
                            Image.asset("assets/icons/back.png", height: 6.h),
                      ),
                      const Spacer(),
                      text_widget(
                        data['name'] ?? 'Deal',
                        fontSize: 19.6.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      const Spacer(flex: 2),
                    ],
                  ),

                  SizedBox(height: 2.h),

                  /// 🔹 Restaurant Info
                  Container(
                    width: Get.width,
                    decoration: BoxDecoration(
                      color: const Color(0xffFFF1CA),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 2.2.h,
                              backgroundImage:
                                  NetworkImage(data['restaurantPicture']),
                            ),
                            SizedBox(width: 2.w),
                            text_widget(
                              data['restaurantName'] ?? 'Restaurant',
                              fontSize: 14.5.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            const Spacer(),
                            text_widget(
                              "See on map",
                              fontSize: 13.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xffB36618),
                              decoration: TextDecoration.underline,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 2.h),

                  /// 🔹 Deal Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: FancyShimmerImage(
                      imageUrl: data['imageUrl'],
                      width: Get.width,
                      height: 26.h,
                      boxFit: BoxFit.cover,
                    ),
                  ),

                  SizedBox(height: 3.h),

                  /// 🔹 Deal Name + Time
                  Row(
                    children: [
                      text_widget(
                        data['name'] ?? "Deal",
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      const Spacer(),
                    ],
                  ),
                  SizedBox(height: 1.h),
                  Row(
                    children: [
                      Image.asset("assets/icons/time.png", height: 2.h),
                      SizedBox(width: 1.4.w),
                      text_widget(
                        data['time'] ?? "10-15 mins",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff929090),
                      ),
                    ],
                  ),

                  SizedBox(height: 2.h),

                  /// 🔹 Price
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      text_widget(
                        "\$",
                        fontSize: 15.sp,
                        color: MyColors.primary1,
                        fontWeight: FontWeight.w600,
                      ),
                      text_widget(
                        (data['price'] as num).toStringAsFixed(2),
                        fontSize: 23.sp,
                        color: MyColors.primary1,
                        fontWeight: FontWeight.bold,
                      ),
                    ],
                  ),

                  SizedBox(height: 2.5.h),

                  /// 🔹 Description
                  text_widget(
                    data['description'] ?? "No description available.",
                    fontSize: 15.sp,
                    color: const Color(0xff858992),
                  ),

                  SizedBox(height: 5.h),

                  /// 🔹 Add to Cart
                  gradientButton(
                    "Add Deal To Cart",
                    font: 15,
                    txtColor: MyColors.white,
                    ontap: () async {
                      final id =
                          DateTime.now().millisecondsSinceEpoch.toString();

                      final added = await cartController.addToCart(
                        CartItemModel(
                          id: id,
                          foodId: widget.dealId,
                          restaurantId: data['restaurantId'] ?? '',
                          name: data['name'],
                          restaurantName: data['restaurantName'],
                          imageUrl: data['imageUrl'],
                          time: data['time'] ?? '',
                          description: data['description'] ?? '',
                          price: (data['price'] as num).toDouble(),
                          selectedAddons: [], // ❌ Deals have no addons
                          quantity: 1,
                          isDeal: true, // ✅ IMPORTANT
                        ),
                      );

                      if (!added) {
                        Get.snackbar(
                          'Different restaurant',
                          'Please finish or clear your current cart before adding items from another restaurant.',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                        return;
                      }

                      Get.snackbar(
                        "Added",
                        "${data['name']} added to cart",
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    },
                    width: 90,
                    height: 5.6,
                    radius: BorderRadius.circular(16.0),
                    isColor: true,
                    isGrediant: false,
                    clr: MyColors.primary,
                  ),

                  SizedBox(height: 10.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
