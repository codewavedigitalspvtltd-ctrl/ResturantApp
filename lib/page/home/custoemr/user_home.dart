import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/models/user.dart';
import 'package:foodapp/page/auth/registration.dart/deal_detail.dart';
import 'package:foodapp/page/home/custoemr/cart_page.dart';
import 'package:foodapp/page/home/custoemr/nearby_resturant.dart';
import 'package:foodapp/page/home/custoemr/notification_page.dart';
import 'package:foodapp/page/home/custoemr/pick_location.dart';
import 'package:foodapp/page/home/custoemr/user_resturant_view.dart';
import 'package:foodapp/services/firestore.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lite_rolling_switch/lite_rolling_switch.dart';
import 'package:place_picker_google/place_picker_google.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class UserHome extends StatefulWidget {
  const UserHome({super.key});

  @override
  State<UserHome> createState() => _UserHomeState();
}

class _UserHomeState extends State<UserHome> {
  final ScrollController _scrollController = ScrollController();
  double _currentPage = 0.0;
  GeoPoint? points;

  LatLng? currentLatLng;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() {
        // divide offset by item width (adjust according to your widget width + padding)
        _currentPage = _scrollController.offset / 120.0;
      });
    });
  }

  bool isDelivery = currentOrderIsDelivery;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          backgroundColor: Colors.white,
          elevation: 0,
          leadingWidth: 18.w,
          leading: Padding(
            padding: const EdgeInsets.only(left: 22.0),
            child: onPress(
                ontap: () {},
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: FancyShimmerImage(
                    imageUrl: currentUser.profileImg,
                    height: 12.h,
                    boxFit: BoxFit.cover,
                    width: 12.h,
                  ),
                )),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              onPress(
                ontap: () async {
                  LocationResult? result = await showDialog(
                    useSafeArea: false,
                    context: context,
                    barrierDismissible: true,
                    barrierColor: Colors.white,
                    builder: (context) => SafeArea(
                      child: Column(
                        children: [
                          SizedBox(height: 1.4.h),
                          Row(
                            children: [
                              SizedBox(width: 2.w),
                              onPress(
                                ontap: () {
                                  Navigator.pop(context);
                                },
                                child: const Icon(
                                  Icons.arrow_back,
                                  color: Colors.black,
                                ),
                              ),
                              const Spacer(),
                              Center(
                                child: text_widget(
                                  "Set your location".tr,
                                  color: MyColors.black,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const Spacer(),
                              onPress(
                                ontap: () {},
                                child: const Icon(
                                  Remix.close_fill,
                                  color: Colors.transparent,
                                ),
                              ),
                              SizedBox(width: 2.w),
                            ],
                          ),
                          SizedBox(height: 2.h),
                          SizedBox(
                            height: 80.h,
                            child: Stack(
                              children: [
                                // PlacePicker without the nearby list
                                Positioned(
                                  top: 0,
                                  left: 0,
                                  right: 0,
                                  bottom: 20.h,
                                  child: PlacePicker(
                                    initialLocation: currentLatLng ??
                                        (currentUser.location != null
                                            ? LatLng(
                                                currentUser.location!.latitude,
                                                currentUser.location!.longitude)
                                            : null),
                                    selectedPlaceWidgetBuilder:
                                        (context, state, selectedPlace) {
                                      return Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          SizedBox(height: 4.h),
                                          if (selectedPlace != null)
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 16.0,
                                                      vertical: 8.0),
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  // Manually close the picker and pass the selected place
                                                  // _showOffsetConfirmationDialog(
                                                  //     context);
                                                  Navigator.of(context)
                                                      .pop(selectedPlace);
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors
                                                      .white, // White background
                                                  foregroundColor: MyColors
                                                      .primary1, // Primary color for text
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 8.0,
                                                      horizontal: 30.0),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                  ),
                                                ),
                                                child: Text(
                                                  "Confirm Location".tr,
                                                  style: TextStyle(
                                                    fontSize: 15.sp,
                                                    fontWeight: FontWeight.bold,
                                                    color: MyColors
                                                        .primary, // Text in MyColors.primary1
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      );
                                    },
                                    onPlacePicked: (result) {
                                      // Handle the selected location

                                      Navigator.of(context).pop(result);
                                    },
                                    enableNearbyPlaces: false,
                                    apiKey: kGoogleApiKey,
                                  ),
                                ),
                                // Accuracy Slider
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );

                  if (result != null) {
                    EasyLoading.show();
                    String loc = result.formattedAddress as String;
                    points = GeoPoint(
                        result.latLng!.latitude, result.latLng!.longitude);

                    if (points != null) {
                      GeoPoint geoPoint = GeoPoint(
                          result.latLng!.latitude, result.latLng!.longitude);
                      currentUser.location = geoPoint;
                      currentUser.address = loc;

                      await Get.find<FirestoreServices>()
                          .updateUser(currentUser);
                      currentUser = await Get.find<FirestoreServices>()
                              .getUser(currentUser.id) ??
                          UserModel();
                      print(currentUser.location);
                      setState(() {});
                    }

                    EasyLoading.dismiss();
                    setState(() {});
                  }
                },
                child: Row(
                  children: [
                    text_widget("Your Location",
                        fontSize: 13.3.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff8C9099)),
                    Icon(
                      Remix.arrow_down_s_line,
                      color: const Color(0xff8C9099),
                      size: 1.7.h,
                    )
                  ],
                ),
              ),
              SizedBox(height: 0.5.h),
              text_widget(
                  currentUser.address == ""
                      ? 'No address set'
                      : currentUser.address,
                  fontSize: 14.sp,
                  // color: Color(0xffBFBFBF),
                  color: MyColors.primary1,
                  fontWeight: FontWeight.w600),
            ],
          ),
          centerTitle: false,
          actions: [
            // SizedBox(width: 2.w),

            LiteRollingSwitch(
              value: !isDelivery,
              width: 130,
              textSize: 14.sp,
              textOn: 'Pickup',
              textOff: 'Delivery',
              colorOn: MyColors.primary1,
              colorOff: MyColors.primary,
              iconOn: Remix.shopping_bag_2_fill,
              textOffColor: Colors.white,
              textOnColor: Colors.white,
              iconOff: Icons.delivery_dining,
              animationDuration: const Duration(milliseconds: 300),
              onChanged: (bool state) {
                setState(() {
                  isDelivery = !state;
                  currentOrderIsDelivery = !state;
                });
              },
              onDoubleTap: () {},
              onSwipe: () {},
              onTap: () {},
            ),

            SizedBox(width: 1.w),
          ]),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 1.5.h),
              Row(
                children: [
                  Expanded(
                    child: textFieldWithPrefixSuffuxIconAndHintText(
                      'Search  here...'.tr,

                      fillColor: Colors.white,
                      isPrefix: true,
                      prefixIcon: "assets/icons/s1.png",
                      isSuffix: true,
                      suffixIcon: "assets/images/filter.png",
                      mainTxtColor: Colors.black,
                      radius: 30,
                      padd: 16,

                      bColor: const Color(0xffE5E3E3),
                      hintColor: const Color(0xff868686),

                      // pColor: MyColors.primary1,
                    ),
                  ),
                  SizedBox(width: 2.w),
                  onPress(
                      ontap: () {
                        Get.to(const CartPage());
                      },
                      child: Image.asset(
                        "assets/images/cart.png",
                        height: 4.5.h,
                      )),
                  SizedBox(width: 2.w),
                  onPress(
                      ontap: () {
                        Get.to(NotificationsPage());
                      },
                      child: Image.asset(
                        "assets/images/bell1.png",
                        height: 4.5.h,
                      )),
                ],
              ),
              SizedBox(height: 3.h),
              Row(
                children: [
                  text_widget(
                    "Recommended Restaurants",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  const Spacer(),
                ],
              ),
              SizedBox(height: 2.5.h),
              SingleChildScrollView(
                controller: _scrollController,
                scrollDirection: Axis.horizontal,
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('users')
                      .where('userType', isEqualTo: 'restaurant')
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final docs = snapshot.data!.docs;

                    if (docs.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: text_widget(
                          "No restaurants available",
                          color: Colors.grey,
                          fontSize: 15.sp,
                        ),
                      );
                    }

                    return Row(
                      children: List.generate(docs.length, (index) {
                        final data = docs[index].data() as Map<String, dynamic>;
                        final image =
                            data['profileImg'] ?? "assets/icons/res1.png";
                        final name = data['name'] ?? "Unnamed";

                        return Padding(
                          padding: const EdgeInsets.only(right: 18),
                          child: GestureDetector(
                            onTap: () {
                              Get.to(() => UserRestaurantView(
                                    restaurantId: data['id'] ?? docs[index].id,
                                  ));
                            },
                            child: Container(
                              width: 28.h,
                              height: 18.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.18),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(18),
                                child: Stack(
                                  children: [
                                    /// IMAGE
                                    image.toString().startsWith("http")
                                        ? FancyShimmerImage(
                                            imageUrl: image,
                                            height: 18.h,
                                            width: 28.h,
                                            boxFit: BoxFit.cover,
                                          )
                                        : Image.asset(
                                            image,
                                            height: 18.h,
                                            width: 28.h,
                                            fit: BoxFit.cover,
                                          ),

                                    /// DARK GRADIENT OVERLAY
                                    Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.transparent,
                                            Colors.black.withOpacity(0.55),
                                          ],
                                        ),
                                      ),
                                    ),

                                    /// RESTAURANT NAME (GLASS BADGE)
                                    Positioned(
                                      bottom: 12,
                                      left: 12,
                                      right: 12,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14, vertical: 8),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.9),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: text_widget(
                                          name,
                                          fontSize: 15.sp,
                                          color: MyColors.primary,
                                          fontWeight: FontWeight.w700,
                                          maxline: 1,
                                          // te: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  },
                ),
              ),
              SizedBox(height: 3.h),
              Row(
                children: [
                  text_widget(
                    "Categories",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  const Spacer(),
                ],
              ),
              SizedBox(height: 2.5.h),
              const MealSelector(),
              SizedBox(height: 3.h),
              Row(
                children: [
                  text_widget(
                    "Deals for you",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  const Spacer(),
                  text_widget(
                    "See All",
                    fontSize: 14.8.sp,
                    fontWeight: FontWeight.w600,
                    color: MyColors.primary1,
                    decoration: TextDecoration.underline,
                  )
                ],
              ),
              SizedBox(height: 2.5.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('deals')
                      // .where('restaurantId', isEqualTo: currentUser.id)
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
                              Get.to(DealDetailView(dealId: doc.id));
                              // Get.to(UserFoodDetailView(
                              //     isEdit: true, restaurantId: deal['id']));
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
                                                maxline: 2,
                                                fontSize: 16.5.sp,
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
                                                maxline: 2,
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
                                                Image.asset(
                                                  "assets/icons/res1.png",
                                                  height: 1.8.h,
                                                ),
                                                SizedBox(width: 1.2.w),
                                                text_widget(
                                                  "Restaurant",
                                                  fontSize: 12.sp,
                                                  color: MyColors.white,
                                                  fontWeight: FontWeight.w400,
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
              SizedBox(height: 3.h),
              Row(
                children: [
                  text_widget(
                    "Nearby Restaurants",
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  const Spacer(),
                  onPress(
                    ontap: () {
                      Get.to(const NearbyRestaurant());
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
                controller: _scrollController,
                scrollDirection: Axis.vertical,
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('users')
                      .where('userType', isEqualTo: 'restaurant')
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final docs = snapshot.data!.docs;

                    if (docs.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: text_widget(
                          "No restaurants available",
                          color: Colors.grey,
                          fontSize: 15.sp,
                        ),
                      );
                    }

                    return Column(
                      children: List.generate(docs.length, (index) {
                        final data = docs[index].data() as Map<String, dynamic>;
                        final image =
                            data['profileImg'] ?? "assets/icons/res1.png";
                        final name = data['name'] ?? "Unnamed";

                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 18.0),
                            child: GestureDetector(
                              onTap: () {
                                Get.to(() => UserRestaurantView(
                                      restaurantId:
                                          data['id'] ?? docs[index].id,
                                    ));
                              },
                              child: Stack(
                                children: [
                                  image.toString().startsWith("http")
                                      ? ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          child: FancyShimmerImage(
                                            imageUrl: image,
                                            height: 20.h,
                                            width: 88.w,
                                            boxFit: BoxFit.cover,
                                          ),
                                        )
                                      : Image.asset(
                                          image,
                                          height: 7.h,
                                        ),
                                  Positioned(
                                    bottom: 12,
                                    left: 12,
                                    right: 12,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.9),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: text_widget(
                                        name,
                                        fontSize: 15.sp,
                                        color: MyColors.primary,
                                        fontWeight: FontWeight.w700,
                                        maxline: 1,
                                        // te: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  },
                ),
              ),
              const SizedBox(height: 15),
              Center(
                child: AnimatedSmoothIndicator(
                  activeIndex: _currentPage.round().clamp(0, 7 - 1),
                  count: 3,
                  effect: ExpandingDotsEffect(
                    activeDotColor: MyColors.primary,
                    dotHeight: 8,
                    dotWidth: 8,
                    spacing: 6,
                  ),
                ),
              ),
              SizedBox(height: 3.h),
              Image.asset("assets/images/img.png"),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }
}

class MealSelector extends StatefulWidget {
  const MealSelector({super.key});

  @override
  State<MealSelector> createState() => _MealSelectorState();
}

class _MealSelectorState extends State<MealSelector> {
  int selectedIndex = 0;

  final List<String> meals = [
    'Breakfast',
    'Lunch',
    'Dinner',
    'Snack',
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(meals.length, (index) {
        final bool isSelected = selectedIndex == index;

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedIndex = index;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: 5.h,
            width: 18.w,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: isSelected ? MyColors.primary : const Color(0xffF5F5F5),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? MyColors.primary
                    : MyColors.primary1.withOpacity(0.4),
                width: 1.2,
              ),
            ),
            child: Center(
              child: text_widget(
                meals[index],
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : MyColors.primary1,
              ),
            ),
          ),
        );
      }),
    );
  }
}
