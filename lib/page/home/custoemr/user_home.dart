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
  final ScrollController _recommendedController = ScrollController();
  final List<String> _categories = const [
    'All',
    'Breakfast',
    'Lunch',
    'Dinner',
    'Snack',
  ];

  double _currentPage = 0.0;
  String _selectedCategory = 'All';
  GeoPoint? points;
  LatLng? currentLatLng;
  bool isDelivery = currentOrderIsDelivery;

  @override
  void initState() {
    super.initState();
    _recommendedController.addListener(() {
      setState(() {
        _currentPage = _recommendedController.offset / 285.0;
      });
    });
  }

  @override
  void dispose() {
    _recommendedController.dispose();
    super.dispose();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> _restaurantStream() {
    return FirebaseFirestore.instance
        .collection('users')
        .where('userType', isEqualTo: 'restaurant')
        .snapshots();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> _categoryItemsStream() {
    if (_selectedCategory == 'All') {
      return FirebaseFirestore.instance.collection('items').snapshots();
    }

    return FirebaseFirestore.instance
        .collection('items')
        .where('category', isEqualTo: _selectedCategory)
        .snapshots();
  }

  Set<String> _restaurantIdsForCategory(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> itemDocs,
  ) {
    return itemDocs
        .map((doc) => doc.data()['restaurantId']?.toString() ?? '')
        .where((id) => id.isNotEmpty)
        .toSet();
  }

  List<QueryDocumentSnapshot<Map<String, dynamic>>> _filteredRestaurants(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> restaurants,
    Set<String> categoryRestaurantIds,
  ) {
    if (_selectedCategory == 'All') return restaurants;

    return restaurants.where((doc) {
      final data = doc.data();
      final id = (data['id'] ?? doc.id).toString();
      return categoryRestaurantIds.contains(id);
    }).toList();
  }

  Future<void> _pickLocation() async {
    final result = await showDialog<LocationResult?>(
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
                  ontap: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back, color: Colors.black),
                ),
                const Spacer(),
                Center(
                  child: text_widget(
                    'Set your location'.tr,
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
                  Positioned.fill(
                    bottom: 20.h,
                    child: PlacePicker(
                      initialLocation: currentLatLng ??
                          (currentUser.location != null
                              ? LatLng(
                                  currentUser.location!.latitude,
                                  currentUser.location!.longitude,
                                )
                              : null),
                      selectedPlaceWidgetBuilder:
                          (context, state, selectedPlace) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height: 4.h),
                            if (selectedPlace != null)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                  vertical: 8.0,
                                ),
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.of(context).pop(selectedPlace);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: MyColors.primary1,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8.0,
                                      horizontal: 30.0,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                  child: Text(
                                    'Confirm Location'.tr,
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.bold,
                                      color: MyColors.primary,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                      onPlacePicked: (value) {
                        Navigator.of(context).pop(value);
                      },
                      enableNearbyPlaces: false,
                      apiKey: kGoogleApiKey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    if (result == null) return;

    EasyLoading.show();
    final loc = result.formattedAddress as String;
    points = GeoPoint(result.latLng!.latitude, result.latLng!.longitude);

    if (points != null) {
      currentUser.location = GeoPoint(
        result.latLng!.latitude,
        result.latLng!.longitude,
      );
      currentUser.address = loc;

      await Get.find<FirestoreServices>().updateUser(currentUser);
      currentUser =
          await Get.find<FirestoreServices>().getUser(currentUser.id) ??
              UserModel();
      setState(() {});
    }

    EasyLoading.dismiss();
  }

  Widget _sectionHeader(
    String title, {
    String? actionLabel,
    VoidCallback? onTap,
  }) {
    return Row(
      children: [
        text_widget(
          title,
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
        ),
        const Spacer(),
        if (actionLabel != null)
          onPress(
            ontap: onTap ?? () {},
            child: text_widget(
              actionLabel,
              fontSize: 14.8.sp,
              fontWeight: FontWeight.w600,
              color: MyColors.primary1,
              decoration: TextDecoration.underline,
            ),
          ),
      ],
    );
  }

  Widget _restaurantEmptyState(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xffFAF7F2),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xffEEE3D2)),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.storefront_outlined,
            color: Color(0xffC2883A),
            size: 34,
          ),
          const SizedBox(height: 10),
          text_widget(
            text,
            fontSize: 14.sp,
            color: const Color(0xff6D6D6D),
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }

  Widget _recommendedRestaurantCard(
      QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    final image = data['profileImg'] ?? 'assets/icons/res1.png';
    final name = data['name'] ?? 'Unnamed';
    final address = (data['address'] ?? 'Address not available').toString();
    final restaurantId = (data['id'] ?? doc.id).toString();

    return Padding(
      padding: const EdgeInsets.only(right: 18),
      child: GestureDetector(
        onTap: () {
          Get.to(() => UserRestaurantView(restaurantId: restaurantId));
        },
        child: Container(
          width: 74.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              children: [
                Positioned.fill(
                  child: image.toString().startsWith('http')
                      ? FancyShimmerImage(
                          imageUrl: image,
                          boxFit: BoxFit.cover,
                        )
                      : Image.asset(
                          image,
                          fit: BoxFit.cover,
                        ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.12),
                          Colors.black.withOpacity(0.66),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 14,
                  left: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.92),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isDelivery
                              ? Icons.delivery_dining
                              : Icons.shopping_bag_outlined,
                          size: 15,
                          color: MyColors.primary1,
                        ),
                        const SizedBox(width: 6),
                        text_widget(
                          isDelivery ? 'Delivery' : 'Pickup',
                          fontSize: 12.sp,
                          color: MyColors.primary1,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 14,
                  right: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xff101010).withOpacity(0.55),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.local_fire_department_rounded,
                          color: Colors.white,
                          size: 15,
                        ),
                        const SizedBox(width: 6),
                        text_widget(
                          _selectedCategory == 'All'
                              ? 'Popular'
                              : _selectedCategory,
                          fontSize: 11.8.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.18),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        text_widget(
                          name,
                          fontSize: 17.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          maxline: 1,
                        ),
                        SizedBox(height: 0.7.h),
                        Row(
                          children: [
                            const Icon(
                              Icons.place_outlined,
                              size: 16,
                              color: Colors.white70,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: text_widget(
                                address,
                                fontSize: 12.8.sp,
                                color: Colors.white70,
                                maxline: 1,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _nearbyRestaurantCard(
      QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    final image = data['profileImg'] ?? 'assets/icons/res1.png';
    final name = data['name'] ?? 'Unnamed';
    final address = (data['address'] ?? 'Address not available').toString();
    final restaurantId = (data['id'] ?? doc.id).toString();

    return Padding(
      padding: const EdgeInsets.only(bottom: 18.0),
      child: GestureDetector(
        onTap: () {
          Get.to(() => UserRestaurantView(restaurantId: restaurantId));
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xffEFE7DA)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 14,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: SizedBox(
                    width: 26.w,
                    height: 12.h,
                    child: image.toString().startsWith('http')
                        ? FancyShimmerImage(
                            imageUrl: image,
                            boxFit: BoxFit.cover,
                          )
                        : Image.asset(
                            image,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: text_widget(
                              name,
                              fontSize: 15.8.sp,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xff1D1D1D),
                              maxline: 1,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xffFFF4E2),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: text_widget(
                              isDelivery ? 'Delivering' : 'Pickup',
                              fontSize: 11.8.sp,
                              fontWeight: FontWeight.w600,
                              color: MyColors.primary1,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 0.8.h),
                      Row(
                        children: [
                          const Icon(
                            Icons.place_outlined,
                            size: 16,
                            color: Color(0xff858992),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: text_widget(
                              address,
                              fontSize: 12.6.sp,
                              color: const Color(0xff858992),
                              maxline: 2,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 1.1.h),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xffF5F5F5),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: text_widget(
                              _selectedCategory == 'All'
                                  ? 'All meals'
                                  : _selectedCategory,
                              fontSize: 11.8.sp,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xff545454),
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            Remix.arrow_right_line,
                            color: MyColors.primary1,
                            size: 2.2.h,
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
  }

  Widget _heroBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            MyColors.primary1,
            const Color(0xffF4A340),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xffF4A340).withOpacity(0.22),
            blurRadius: 18,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                text_widget(
                  isDelivery
                      ? 'Find $_selectedCategory meals delivered fast'
                      : 'Pick up your $_selectedCategory favorites nearby',
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  maxline: 2,
                ),
                SizedBox(height: 1.h),
                text_widget(
                  'Browse restaurants matched to your selected category and order flow.',
                  fontSize: 13.sp,
                  color: Colors.white.withOpacity(0.88),
                  maxline: 2,
                ),
              ],
            ),
          ),
          SizedBox(width: 4.w),
          Container(
            width: 14.w,
            height: 14.w,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.16),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.restaurant_menu,
              color: Colors.white,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFCFAF7),
      appBar: AppBar(
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        backgroundColor: const Color(0xffFCFAF7),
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
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            onPress(
              ontap: _pickLocation,
              child: Row(
                children: [
                  text_widget(
                    'Your Location',
                    fontSize: 13.3.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff8C9099),
                  ),
                  Icon(
                    Remix.arrow_down_s_line,
                    color: const Color(0xff8C9099),
                    size: 1.7.h,
                  ),
                ],
              ),
            ),
            SizedBox(height: 0.5.h),
            text_widget(
              currentUser.address.isEmpty
                  ? 'No address set'
                  : currentUser.address,
              fontSize: 14.sp,
              color: MyColors.primary1,
              fontWeight: FontWeight.w600,
              maxline: 1,
            ),
          ],
        ),
        centerTitle: false,
        actions: [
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
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: _restaurantStream(),
          builder: (context, restaurantSnapshot) {
            if (!restaurantSnapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final allRestaurants = restaurantSnapshot.data!.docs;

            return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: _categoryItemsStream(),
              builder: (context, itemSnapshot) {
                if (!itemSnapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final categoryRestaurantIds =
                    _restaurantIdsForCategory(itemSnapshot.data!.docs);
                final filteredRestaurants = _filteredRestaurants(
                  allRestaurants,
                  categoryRestaurantIds,
                );
                final recommendedRestaurants =
                    filteredRestaurants.take(6).toList();
                final indicatorCount = recommendedRestaurants.isEmpty
                    ? 1
                    : recommendedRestaurants.length;

                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22.0,
                      vertical: 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 1.5.h),
                        Row(
                          children: [
                            Expanded(
                              child: textFieldWithPrefixSuffuxIconAndHintText(
                                'Search here...'.tr,
                                fillColor: Colors.white,
                                isPrefix: true,
                                prefixIcon: 'assets/icons/s1.png',
                                isSuffix: true,
                                suffixIcon: 'assets/images/filter.png',
                                mainTxtColor: Colors.black,
                                radius: 30,
                                padd: 16,
                                bColor: const Color(0xffE5E3E3),
                                hintColor: const Color(0xff868686),
                              ),
                            ),
                            SizedBox(width: 2.w),
                            onPress(
                              ontap: () => Get.to(const CartPage()),
                              child: Image.asset(
                                'assets/images/cart.png',
                                height: 4.5.h,
                              ),
                            ),
                            SizedBox(width: 2.w),
                            onPress(
                              ontap: () => Get.to(NotificationsPage()),
                              child: Image.asset(
                                'assets/images/bell1.png',
                                height: 4.5.h,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 2.6.h),
                        _heroBanner(),
                        SizedBox(height: 3.h),
                        _sectionHeader('Categories'),
                        SizedBox(height: 2.h),
                        CategoryTabs(
                          categories: _categories,
                          selectedCategory: _selectedCategory,
                          onChanged: (value) {
                            setState(() {
                              _selectedCategory = value;
                              _currentPage = 0;
                            });
                            if (_recommendedController.hasClients) {
                              _recommendedController.jumpTo(0);
                            }
                          },
                        ),
                        SizedBox(height: 3.2.h),
                        _sectionHeader('Recommended Restaurants'),
                        SizedBox(height: 2.2.h),
                        if (recommendedRestaurants.isEmpty)
                          _restaurantEmptyState(
                            'No restaurants found for $_selectedCategory yet.',
                          )
                        else
                          SizedBox(
                            height: 24.h,
                            child: ListView(
                              controller: _recommendedController,
                              scrollDirection: Axis.horizontal,
                              children: recommendedRestaurants
                                  .map(_recommendedRestaurantCard)
                                  .toList(),
                            ),
                          ),
                        SizedBox(height: 1.8.h),
                        if (recommendedRestaurants.isNotEmpty)
                          Center(
                            child: AnimatedSmoothIndicator(
                              activeIndex: _currentPage.round().clamp(
                                    0,
                                    indicatorCount - 1,
                                  ),
                              count: indicatorCount,
                              effect: ExpandingDotsEffect(
                                activeDotColor: MyColors.primary,
                                dotColor: const Color(0xffD9D1C5),
                                dotHeight: 8,
                                dotWidth: 8,
                                spacing: 6,
                              ),
                            ),
                          ),
                        SizedBox(height: 3.2.h),
                        _sectionHeader(
                          'Deals for you',
                          actionLabel: 'See All',
                        ),
                        SizedBox(height: 2.5.h),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: StreamBuilder<QuerySnapshot>(
                            stream: FirebaseFirestore.instance
                                .collection('deals')
                                .snapshots(),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              }

                              if (!snapshot.hasData ||
                                  snapshot.data!.docs.isEmpty) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12.0,
                                  ),
                                  child: text_widget(
                                    'No ongoing deals available',
                                    color: Colors.grey,
                                    fontSize: 15.sp,
                                  ),
                                );
                              }

                              final deals = snapshot.data!.docs;

                              return Row(
                                children: deals.map((doc) {
                                  final deal =
                                      doc.data() as Map<String, dynamic>;

                                  return Padding(
                                    padding: const EdgeInsets.only(right: 18.0),
                                    child: onPress(
                                      ontap: () {
                                        Get.to(DealDetailView(dealId: doc.id));
                                      },
                                      child: Container(
                                        width: 75.w,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(19),
                                          color: const Color(0xffFD2929),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  const BorderRadius.only(
                                                topLeft: Radius.circular(19),
                                                topRight: Radius.circular(19),
                                              ),
                                              child: deal['imageUrl'] != null
                                                  ? FancyShimmerImage(
                                                      imageUrl:
                                                          deal['imageUrl'],
                                                      width: double.infinity,
                                                      height: 15.h,
                                                      boxFit: BoxFit.cover,
                                                    )
                                                  : Image.asset(
                                                      'assets/images/pizza.png',
                                                      width: double.infinity,
                                                      height: 18.h,
                                                      fit: BoxFit.cover,
                                                    ),
                                            ),
                                            SizedBox(height: 0.4.h),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 12.0,
                                                vertical: 12,
                                              ),
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        text_widget(
                                                          deal['name'] ??
                                                              'Unnamed Deal',
                                                          maxline: 2,
                                                          fontSize: 16.5.sp,
                                                          color: MyColors.white,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                        SizedBox(height: 0.9.h),
                                                        text_widget(
                                                          deal['description']
                                                                      ?.isNotEmpty ==
                                                                  true
                                                              ? deal[
                                                                  'description']
                                                              : 'No description',
                                                          fontSize: 14.sp,
                                                          maxline: 2,
                                                          color: MyColors.white,
                                                          fontWeight:
                                                              FontWeight.w400,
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
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                      SizedBox(height: 0.9.h),
                                                      Row(
                                                        children: [
                                                          Image.asset(
                                                            'assets/icons/res1.png',
                                                            height: 1.8.h,
                                                          ),
                                                          SizedBox(
                                                              width: 1.2.w),
                                                          text_widget(
                                                            'Restaurant',
                                                            fontSize: 12.sp,
                                                            color:
                                                                MyColors.white,
                                                            fontWeight:
                                                                FontWeight.w400,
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
                        SizedBox(height: 3.2.h),
                        _sectionHeader(
                          _selectedCategory == 'All'
                              ? 'Nearby Restaurants'
                              : '$_selectedCategory Spots Nearby',
                          actionLabel: 'See All',
                          onTap: () => Get.to(const NearbyRestaurant()),
                        ),
                        SizedBox(height: 2.2.h),
                        if (filteredRestaurants.isEmpty)
                          _restaurantEmptyState(
                            'No nearby restaurants match $_selectedCategory right now.',
                          )
                        else
                          Column(
                            children: filteredRestaurants
                                .map(_nearbyRestaurantCard)
                                .toList(),
                          ),
                        SizedBox(height: 10.h),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class CategoryTabs extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final ValueChanged<String> onChanged;

  const CategoryTabs({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.map((category) {
          final isSelected = category == selectedCategory;

          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => onChanged(category),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? MyColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color:
                        isSelected ? MyColors.primary : const Color(0xffE8DFD3),
                  ),
                  boxShadow: [
                    if (isSelected)
                      BoxShadow(
                        color: MyColors.primary.withOpacity(0.18),
                        blurRadius: 14,
                        offset: const Offset(0, 8),
                      ),
                  ],
                ),
                child: text_widget(
                  category,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : MyColors.primary1,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
