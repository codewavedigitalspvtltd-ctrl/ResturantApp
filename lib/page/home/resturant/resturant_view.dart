import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/models/food.dart';
import 'package:foodapp/page/auth/registration.dart/add_item.dart';
import 'package:foodapp/page/home/resturant/all_deals.dart';
import 'package:foodapp/page/home/resturant/food_detail_view.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class RestaurantView extends StatefulWidget {
  const RestaurantView({super.key});

  @override
  State<RestaurantView> createState() => _RestaurantViewState();
}

class _RestaurantViewState extends State<RestaurantView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: gradientButton(
        "Add Item",
        font: 15,
        txtColor: MyColors.white,
        ontap: () {
          Get.to(const AddItem());
        },
        width: 90,
        height: 5.6,
        radius: BorderRadius.circular(16.0),
        isColor: true,
        isGrediant: false,
        clr: MyColors.primary,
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
          "Items",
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
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('deals')
                      .where('restaurantId', isEqualTo: currentUser.id)
                      // .orderBy('createdAt', descending: true)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: text_widget(
                          "No ongoing deals available",
                          color: Colors.grey,
                          fontSize: 15.sp,
                        ),
                      );
                    }

                    final deals = snapshot.data!.docs;

                    return Row(
                      children: deals.map((doc) {
                        final deal = doc.data() as Map<String, dynamic>;

                        return Padding(
                          padding: const EdgeInsets.only(right: 18.0),
                          child: onPress(
                            ontap: () {
                              // You can navigate to your detail screen here
                              // Get.to(FoodDetailView(isEdit: true, item: deal));
                            },
                            child: Container(
                              width: 75.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(19),
                                color: const Color(0xffFD2929),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // ---------- Deal Image ----------
                                  ClipRRect(
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(19),
                                      topRight: Radius.circular(19),
                                    ),
                                    child: deal['imageUrl'] != null
                                        ? FancyShimmerImage(
                                            imageUrl: deal['imageUrl'],
                                            width: double.infinity,
                                            height: 15.h,
                                            boxFit: BoxFit.cover,
                                          )
                                        : Image.asset(
                                            "assets/images/pizza.png",
                                            width: double.infinity,
                                            height: 18.h,
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                  SizedBox(height: 0.4.h),

                                  // ---------- Deal Info ----------
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12.0, vertical: 12),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              text_widget(
                                                deal['name'] ?? 'Unnamed Deal',
                                                fontSize: 17.5.sp,
                                                color: MyColors.white,
                                                fontWeight: FontWeight.w700,
                                              ),
                                              SizedBox(height: 0.9.h),
                                              text_widget(
                                                deal['description']
                                                            ?.isNotEmpty ==
                                                        true
                                                    ? deal['description']
                                                    : "No description",
                                                fontSize: 14.sp,
                                                color: MyColors.white,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ],
                                          ),
                                        ),
                                        const Spacer(),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            text_widget(
                                              "\$${(deal['price'] ?? 0).toStringAsFixed(2)}",
                                              fontSize: 17.5.sp,
                                              color: MyColors.white,
                                              fontWeight: FontWeight.w700,
                                            ),
                                            SizedBox(height: 0.9.h),
                                            Row(
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    // Edit logic (optional)
                                                  },
                                                  child: Image.asset(
                                                    "assets/icons/pin1.png",
                                                    height: 2.6.h,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                SizedBox(width: 2.w),
                                                GestureDetector(
                                                  onTap: () async {
                                                    bool confirm = false;

                                                    await Get.dialog(
                                                      AlertDialog(
                                                        shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        16)),
                                                        title: const Text(
                                                            "Delete Deal"),
                                                        content: const Text(
                                                            "Are you sure you want to delete this deal?"),
                                                        actions: [
                                                          TextButton(
                                                            onPressed: () {
                                                              confirm = false;
                                                              Get.back();
                                                            },
                                                            child: const Text(
                                                                "Cancel"),
                                                          ),
                                                          TextButton(
                                                            onPressed: () {
                                                              confirm = true;
                                                              Get.back();
                                                            },
                                                            child: const Text(
                                                              "Delete",
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .red),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    );

                                                    if (confirm) {
                                                      await FirebaseFirestore
                                                          .instance
                                                          .collection('deals')
                                                          .doc(deal['id'])
                                                          .delete();
                                                      Get.snackbar("Deleted",
                                                          "Deal removed successfully");
                                                    }
                                                  },
                                                  child: Image.asset(
                                                    "assets/icons/del.png",
                                                    height: 2.6.h,
                                                    color: Colors.white,
                                                  ),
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
                      }).toList(),
                    );
                  },
                ),
              ),
              SizedBox(height: 4.h),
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
              restaurantItems(),
            ],
          ),
        ),
      ),
    );
  }

  String selectedCategory = 'All';
  List<String> categories = [
    'All',
    'Pizza',
    'Burger',
    'Fries',
    'Drinks',
    'Snacks',
    'Fruits'
  ];
  restaurantItems() {
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(6, (index) {
              List imgs = [
                "assets/icons/cat1.png", // Fries
                "assets/icons/cat2.png", // Pizza
                "assets/icons/cat3.png", // Burger
                "assets/icons/cat4.png", // Drinks
                "assets/icons/cat5.png", // Fruits
                "assets/icons/cat6.png", // Snacks
              ];

              List categories = [
                'Fries',
                'Pizza',
                'Burger',
                'Drinks',
                'Fruits',
                'Snacks'
              ];

              final isSelected = selectedCategory == categories[index];

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedCategory = categories[index];
                  });
                },
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 12.0),
                      padding: EdgeInsets.all(isSelected ? 6 : 0),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isSelected
                              ? MyColors.primary
                              : Colors.transparent,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Image.asset(
                        imgs[index],
                        height: 8.h,
                      ),
                    ),
                    // SizedBox(height: 1.h),
                    // text_widget(
                    //   categories[index],
                    //   color: isSelected ? MyColors.primary : Colors.black,
                    //   fontWeight:
                    //       isSelected ? FontWeight.w600 : FontWeight.normal,
                    //   fontSize: 14.sp,
                    // ),
                  ],
                ),
              );
            }),
          ),
        ),
        SizedBox(height: 3.h),
        SizedBox(
          height: 65.h,
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('items')
                .where('restaurantId', isEqualTo: currentUser.id)
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              var allItems = snapshot.data!.docs
                  .map((d) =>
                      FoodItemModel.fromMap(d.data() as Map<String, dynamic>))
                  .toList();

              var filtered = selectedCategory == 'All'
                  ? allItems
                  : allItems
                      .where((e) => e.category == selectedCategory)
                      .toList();

              return GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filtered.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.8),
                itemBuilder: (context, index) {
                  final item = filtered[index];
                  return onPress(
                    ontap: () =>
                        Get.to(FoodDetailView(isEdit: false, item: item)),
                    child: Container(
                      decoration: BoxDecoration(
                        color: MyColors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              blurRadius: 5)
                        ],
                      ),
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: FancyShimmerImage(
                                imageUrl: item.imageUrl,
                                height: 14.h,
                                width: Get.width,
                                boxFit: BoxFit.cover),
                          ),
                          SizedBox(height: 1.h),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                text_widget(item.name,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600),
                                SizedBox(height: 1.h),
                                text_widget(item.time, color: Colors.grey),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    text_widget("\$${item.price}",
                                        color: MyColors.primary1),
                                    Image.asset("assets/icons/del.png",
                                        height: 2.2.h),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
