import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/custoemr/user_resturant_view.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';

class NearbyRestaurant extends StatefulWidget {
  const NearbyRestaurant({super.key});

  @override
  State<NearbyRestaurant> createState() => _NearbyRestaurantState();
}

class _NearbyRestaurantState extends State<NearbyRestaurant> {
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
            ontap: () => Get.back(),
            child: Image.asset("assets/icons/back.png", height: 6.h),
          ),
        ),
        title: text_widget(
          "Nearby Restaurants",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),

      // 🔹 Body
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .where('userType',
                isEqualTo: 'restaurant') // ✅ only restaurant users
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No restaurants found"));
          }

          final restaurants = snapshot.data!.docs;

          return Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12.0),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemCount: restaurants.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                final data =
                    restaurants[index].data() as Map<String, dynamic>? ?? {};
                final name = data['name'] ?? 'Restaurant';
                final imageUrl = data['profileImg'] ?? '';

                return onPress(
                  ontap: () {
                    Get.to(() => UserRestaurantView(
                          restaurantId: restaurants[index].id,
                        ));
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: imageUrl.isNotEmpty
                              ? FancyShimmerImage(
                                  imageUrl: imageUrl,
                                  height: 7.h,
                                  width: 7.h,
                                  boxFit: BoxFit.cover,
                                  errorWidget: const Icon(Icons.restaurant),
                                )
                              : Image.asset(
                                  "assets/icons/res1.png",
                                  height: 7.h,
                                ),
                        ),
                        SizedBox(height: 0.8.h),
                        text_widget(
                          name,
                          fontSize: 12.5.sp,
                          color: const Color(0xff1E1E1E),
                          fontWeight: FontWeight.w500,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
