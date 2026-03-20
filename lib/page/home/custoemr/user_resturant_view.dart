import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/models/user.dart';
import 'package:foodapp/page/home/custoemr/user_deals.dart';
import 'package:foodapp/page/home/custoemr/user_fodd_Detail.dart';
import 'package:foodapp/services/firestore.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';

class UserRestaurantView extends StatefulWidget {
  final String restaurantId;
  const UserRestaurantView({super.key, required this.restaurantId});

  @override
  State<UserRestaurantView> createState() => _UserRestaurantViewState();
}

class _UserRestaurantViewState extends State<UserRestaurantView> {
  String selectedCategory = "All";
  List<String> categories = [
    "All",
    "Pizza",
    "Burger",
    "Fries",
    "Drinks",
    "Snacks",
    "Fruits"
  ];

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
              ontap: () {
                Get.back();
              },
              child: Image.asset(
                "assets/icons/back.png",
                height: 6.h,
              )),
        ),
        title: text_widget(
          "Restaurant Details",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),

      /// BODY
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔹 Restaurant Header
              SizedBox(height: 1.5.h),
              StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('users')
                    .doc(widget.restaurantId)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final data = snapshot.data!.data() as Map<String, dynamic>;
                  return Column(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: data['coverImg'] != null
                                ? FancyShimmerImage(
                                    imageUrl: data['coverImg'],
                                    height: 16.h,
                                    width: Get.width,
                                    boxFit: BoxFit.cover,
                                  )
                                : Image.asset(
                                    "assets/icons/food.png",
                                    height: 16.h,
                                    width: Get.width,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                          Positioned.fill(
                            bottom: -4.h,
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: ClipOval(
                                child: data['profileImg'] != null
                                    ? FancyShimmerImage(
                                        imageUrl: data['profileImg'],
                                        height: 8.h,
                                        width: 8.h,
                                        boxFit: BoxFit.cover,
                                      )
                                    : Image.asset(
                                        "assets/icons/res1.png",
                                        height: 8.h,
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5.h),
                      text_widget(
                        data['name'] ?? "Restaurant Name",
                        color: MyColors.primary1,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(height: 1.h),
                      text_widget(
                        data['address'] ?? "Location not available",
                        fontSize: 14.sp,
                        color: const Color(0xff9E9A9A),
                      ),
                      SizedBox(height: 1.6.h),
                      InkWell(
                          onTap: () async {
                            UserModel? user =
                                await Get.find<FirestoreServices>()
                                    .getUser(data['id']);
                            if (user != null && user.location != null) {
                              openMap(
                                user.location!.latitude,
                                user.location!.longitude,
                              );
                            } else {
                              EasyLoading.showInfo(
                                  "Location not available for this restaurant");
                            }
                          },
                          child: text_widget(
                            "See on map",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xffB36618),
                            decoration: TextDecoration.underline,
                          )),
                    ],
                  );
                },
              ),

              /// 🔹 Ongoing Deals Section
              SizedBox(height: 4.h),
              Row(
                children: [
                  text_widget(
                    "Ongoing Deals",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  const Spacer(),
                  onPress(
                    ontap: () {
                      // Get.to(() => UserAllDeals(restaurantId: widget.restaurantId));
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
              SizedBox(height: 2.h),
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('deals')
                    .where('restaurantId', isEqualTo: widget.restaurantId)
                    // .orderBy('createdAt', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final deals = snapshot.data!.docs;
                  if (deals.isEmpty) {
                    return text_widget("No deals available",
                        color: Colors.grey, fontSize: 15.sp);
                  }
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: deals.map((doc) {
                        final deal = doc.data() as Map<String, dynamic>;
                        return Padding(
                          padding: const EdgeInsets.only(right: 18.0),
                          child: onPress(
                            ontap: () {
                              // Get.to(() => UserFoodDetailView(
                              //       isEdit: true,
                              //       dealData: deal,
                              //     ));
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
                                  ClipRRect(
                                    borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(19),
                                        topRight: Radius.circular(19)),
                                    child: deal['imageUrl'] != null
                                        ? FancyShimmerImage(
                                            imageUrl: deal['imageUrl'],
                                            height: 18.h,
                                            width: double.infinity,
                                            boxFit: BoxFit.cover,
                                          )
                                        : Image.asset(
                                            "assets/images/pizza.png",
                                            height: 18.h,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                  SizedBox(height: 0.4.h),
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
                                                deal['name'] ?? "Deal",
                                                maxline: 2,
                                                fontSize: 17.5.sp,
                                                color: MyColors.white,
                                                fontWeight: FontWeight.w700,
                                              ),
                                              SizedBox(height: 0.9.h),
                                              text_widget(
                                                deal['description'] ??
                                                    "No description",
                                                fontSize: 14.sp,
                                                color: MyColors.white,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ],
                                          ),
                                        ),
                                        // const Spacer(),
                                        text_widget(
                                          "\$${(deal['price'] ?? 0).toStringAsFixed(2)}",
                                          fontSize: 17.5.sp,
                                          color: MyColors.white,
                                          fontWeight: FontWeight.w700,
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
                    ),
                  );
                },
              ),

              /// 🔹 Category Filter Buttons
              SizedBox(height: 3.h),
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

              /// 🔹 Foods Grid
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('items')
                    .where('restaurantId', isEqualTo: widget.restaurantId)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  var foods = snapshot.data!.docs
                      .map((e) => e.data() as Map<String, dynamic>)
                      .toList();

                  if (selectedCategory != "All") {
                    foods = foods
                        .where((f) => f['category'] == selectedCategory)
                        .toList();
                  }

                  if (foods.isEmpty) {
                    return text_widget("No items found",
                        color: Colors.grey, fontSize: 15.sp);
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: foods.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.78),
                    itemBuilder: (context, index) {
                      final item = foods[index];
                      return onPress(
                        ontap: () {
                          Get.to(() => UserFoodDetailView(
                                isEdit: true,
                                foodId: item['id'],
                              ));
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: MyColors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                blurRadius: 5,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    topRight: Radius.circular(20)),
                                child: item['imageUrl'] != null
                                    ? FancyShimmerImage(
                                        imageUrl: item['imageUrl'],
                                        height: 14.h,
                                        width: double.infinity,
                                        boxFit: BoxFit.cover,
                                      )
                                    : Image.asset("assets/icons/food.png",
                                        height: 14.h, fit: BoxFit.cover),
                              ),
                              SizedBox(height: 1.h),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    text_widget(item['name'] ?? "Food",
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600),
                                    SizedBox(height: 1.h),
                                    Row(
                                      children: [
                                        Image.asset("assets/icons/time.png",
                                            height: 1.86.h),
                                        SizedBox(width: 1.w),
                                        text_widget(
                                          item['time'] ?? "10-15 mins",
                                          fontSize: 13.sp,
                                          color: const Color(0xff929090),
                                        ),
                                        const Spacer(),
                                        text_widget(
                                          "\$${(item['price'] ?? 0).toStringAsFixed(2)}",
                                          fontSize: 14.sp,
                                          color: MyColors.primary1,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ],
                                    ),
                                    text_widget(
                                      item['description'],
                                      fontSize: 14.sp,
                                      maxline: 2,
                                      color: MyColors.grey,
                                      fontWeight: FontWeight.w400,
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
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }
}
