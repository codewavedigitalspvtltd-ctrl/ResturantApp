import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/cart.dart';
import 'package:foodapp/models/cart.dart';
import 'package:foodapp/page/home/custoemr/all_reviews.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CustomCounter extends StatefulWidget {
  final bool isSmall;
  const CustomCounter({super.key, this.isSmall = false});

  @override
  State<CustomCounter> createState() => _CustomCounterState();
}

class _CustomCounterState extends State<CustomCounter> {
  int _count = 1;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onTap: () => setState(() => _count = _count > 1 ? _count - 1 : 1),
          child: Container(
            width: widget.isSmall ? 25 : 35,
            height: widget.isSmall ? 25 : 35,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.orange, width: 2),
            ),
            child: Icon(Icons.remove,
                color: Colors.orange, size: widget.isSmall ? 18 : 22),
          ),
        ),
        SizedBox(width: widget.isSmall ? 15 : 25),
        Text(
          _count.toString().padLeft(2, '0'),
          style: GoogleFonts.plusJakartaSans(
            fontSize: widget.isSmall ? 16.sp : 17.sp,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
        SizedBox(width: widget.isSmall ? 15 : 25),
        InkWell(
          onTap: () => setState(() => _count++),
          child: Container(
            width: widget.isSmall ? 25 : 35,
            height: widget.isSmall ? 25 : 35,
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
            child: Icon(Icons.add,
                color: Colors.white, size: widget.isSmall ? 18 : 22),
          ),
        ),
      ],
    );
  }
}

class UserFoodDetailView extends StatefulWidget {
  final bool isEdit;
  final String foodId;
  const UserFoodDetailView({
    super.key,
    this.isEdit = false,
    required this.foodId,
  });

  @override
  State<UserFoodDetailView> createState() => _UserFoodDetailViewState();
}

class _UserFoodDetailViewState extends State<UserFoodDetailView> {
  bool show1 = false, show2 = false, show3 = false;
  List<String> selectedAddons = [];
  final CartController cartController = Get.find<CartController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('items')
            .doc(widget.foodId)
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
                        data['name'] ?? 'Food Name',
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
                            Image.asset("assets/icons/res1.png", height: 3.6.h),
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
                        SizedBox(height: 1.h),
                        Row(
                          children: [
                            Icon(Remix.star_fill,
                                color: const Color(0xffFFC529), size: 1.9.h),
                            SizedBox(width: 2.w),
                            text_widget(
                              "${data['rating'] ?? 4.5}",
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 13.4.sp,
                            ),
                            SizedBox(width: 2.w),
                            text_widget(
                              "(30+)",
                              color: const Color(0xff929090),
                              fontWeight: FontWeight.w500,
                              fontSize: 13.sp,
                            ),
                            const Spacer(),
                            onPress(
                              ontap: () => Get.to(
                                () => ReviewsPage(
                                  restaurantId:
                                      data['restaurantId']?.toString(),
                                ),
                              ),
                              child: text_widget(
                                "See Review",
                                fontSize: 13.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xffFFB823),
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 2.h),

                  /// 🔹 Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: data['imageUrl'] != null
                        ? FancyShimmerImage(
                            imageUrl: data['imageUrl'],
                            width: Get.width,
                            boxFit: BoxFit.cover)
                        : Image.asset("assets/icons/food1.png"),
                  ),

                  SizedBox(height: 3.h),

                  /// 🔹 Food Name, Time
                  Row(
                    children: [
                      text_widget(
                        data['name'] ?? "Food Name",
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

                  /// 🔹 Price + Counter
                  Row(
                    children: [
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
                            (data['price'] ?? 0).toStringAsFixed(2),
                            fontSize: 23.sp,
                            color: MyColors.primary1,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                      const Spacer(),
                      const CustomCounter(),
                    ],
                  ),

                  SizedBox(height: 2.5.h),

                  /// 🔹 Description
                  text_widget(
                    data['description'] ??
                        "No description available for this item.",
                    fontSize: 15.sp,
                    color: const Color(0xff858992),
                  ),

                  SizedBox(height: 2.5.h),

                  /// 🔹 Choice of Add-ons (static for now)
                  /// 🔹 Choice of Add On
                  text_widget(
                    "Choice of Add On",
                    fontWeight: FontWeight.bold,
                    fontSize: 17.sp,
                  ),
                  SizedBox(height: 2.h),

                  if (data['choices'] != null &&
                      (data['choices'] as List).isNotEmpty)
                    Column(
                      children: List.generate((data['choices'] as List).length,
                          (index) {
                        final addon = (data['choices'] as List)[index]
                            as Map<String, dynamic>;
                        final name = addon['name'] ?? 'Add-on';
                        final price = addon['price'] ?? 0.0;
                        final image =
                            addon['imageUrl'] ?? 'assets/icons/f3.png';
                        final isSelected = selectedAddons.contains(name);

                        return Padding(
                          padding: EdgeInsets.only(bottom: 2.h),
                          child: Row(
                            children: [
                              image.toString().startsWith('http')
                                  ? FancyShimmerImage(
                                      imageUrl: image,
                                      height: 5.6.h,
                                      width: 5.6.h,
                                      boxFit: BoxFit.cover,
                                    )
                                  : Image.asset(image, height: 5.6.h),
                              SizedBox(width: 3.w),
                              text_widget(name, fontSize: 15.sp),
                              const Spacer(),
                              text_widget(
                                "+\$${(price as num).toStringAsFixed(2)}",
                                fontSize: 15.sp,
                              ),
                              SizedBox(width: 2.w),
                              onPress(
                                ontap: () {
                                  setState(() {
                                    if (isSelected) {
                                      selectedAddons.remove(name);
                                    } else {
                                      selectedAddons.add(name);
                                    }
                                  });
                                },
                                child: Image.asset(
                                  isSelected
                                      ? "assets/icons/radio.png"
                                      : "assets/icons/radio1.png",
                                  height: 3.4.h,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    )
                  else
                    text_widget(
                      "No add-ons available",
                      color: Colors.grey,
                      fontSize: 14.sp,
                    ),
                  SizedBox(height: 4.h),

                  /// 🔹 Add to Cart
                  gradientButton(
                    "Add To Cart",
                    font: 15,
                    txtColor: MyColors.white,
                    ontap: () async {
                      final id =
                          DateTime.now().millisecondsSinceEpoch.toString();
                      final restaurantId =
                          data['restaurantId']?.toString() ?? '';
                      String restaurantName =
                          data['restaurantName']?.toString() ?? '';

                      if (restaurantId.isNotEmpty && restaurantName.isEmpty) {
                        final restaurantDoc = await FirebaseFirestore.instance
                            .collection('users')
                            .doc(restaurantId)
                            .get();
                        final restaurantData =
                            restaurantDoc.data() ?? <String, dynamic>{};
                        restaurantName =
                            restaurantData['name']?.toString() ?? 'Restaurant';
                      }

                      List<Map<String, dynamic>> addons = [];
                      if (data['choices'] != null) {
                        for (var a in data['choices']) {
                          if (selectedAddons.contains(a["name"])) {
                            addons.add({
                              "name": a["name"],
                              "price": a["price"],
                              "imageUrl": a["imageUrl"],
                            });
                          }
                        }
                      }

                      final added = await cartController.addToCart(
                        CartItemModel(
                          id: id,
                          foodId: widget.foodId,
                          restaurantId: restaurantId,
                          name: data["name"],
                          restaurantName: restaurantName,
                          imageUrl: data["imageUrl"],
                          time: data['time']?.toString() ?? '',
                          description: data['description']?.toString() ?? '',
                          price: (data["price"] as num).toDouble(),
                          selectedAddons: addons,
                          quantity: 1,
                          isDeal: data['isDeal'] ?? false,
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

  Widget _addonRow(String img, String name, String price, bool selected,
      VoidCallback onTap) {
    return Row(
      children: [
        Image.asset(img, height: 5.6.h),
        SizedBox(width: 3.w),
        text_widget(name, fontSize: 15.sp),
        const Spacer(),
        text_widget(price, fontSize: 15.sp),
        SizedBox(width: 2.w),
        onPress(
          ontap: onTap,
          child: Image.asset(
              selected ? "assets/icons/radio.png" : "assets/icons/radio1.png",
              height: 3.4.h),
        ),
      ],
    );
  }
}
