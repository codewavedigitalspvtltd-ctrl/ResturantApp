import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/registration.dart/add_deal.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AllDeals extends StatefulWidget {
  const AllDeals({super.key});

  @override
  State<AllDeals> createState() => _AllDealsState();
}

class _AllDealsState extends State<AllDeals> {
  Future<void> deleteDeal(String id) async {
    bool confirm = false;

    await Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Delete Deal"),
        content: const Text("Are you sure you want to delete this deal?"),
        actions: [
          TextButton(
            onPressed: () {
              confirm = false;
              Get.back();
            },
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              confirm = true;
              Get.back();
            },
            child: const Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm) {
      await FirebaseFirestore.instance.collection('deals').doc(id).delete();
      Get.snackbar("Deleted", "Deal removed successfully");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: gradientButton(
        "Add New Deal",
        font: 15,
        txtColor: MyColors.white,
        ontap: () {
          Get.to(const AddDeal());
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
            ontap: () => Get.back(),
            child: Image.asset("assets/icons/back.png", height: 6.h),
          ),
        ),
        title: text_widget(
          "Deals For You",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 12),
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
              return Center(
                child: text_widget(
                  "No deals added yet",
                  color: Colors.grey,
                  fontSize: 16.sp,
                ),
              );
            }

            final deals = snapshot.data!.docs;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 1.5.h),
                  ...deals.map((doc) {
                    final deal = doc.data() as Map<String, dynamic>;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 18.0),
                      child: Container(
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
                                  ? FancyShimmerImage(imageUrl:
                                      deal['imageUrl'],
                                      width: double.infinity,
                                      height: 22.h,
                                      boxFit: BoxFit.cover,
                                    )
                                  : Image.asset(
                                      "assets/images/pizza.png",
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                            ),

                            // ---------- Deal Info ----------
                            SizedBox(height: 0.4.h),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12.0, vertical: 12),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // -------- Left Info --------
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
                                          deal['description']?.isNotEmpty ==
                                                  true
                                              ? deal['description']
                                              : "No description",
                                          fontSize: 14.sp,
                                          color: MyColors.white,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        SizedBox(height: 0.6.h),
                                        text_widget(
                                          deal['time'] ?? '',
                                          fontSize: 13.sp,
                                          color: Colors.white70,
                                        ),
                                      ],
                                    ),
                                  ),

                                  // -------- Right Info --------
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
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
                                          // Edit button (optional)
                                          GestureDetector(
                                            onTap: () {
                                              // You can add navigation to edit later
                                            },
                                            child: Image.asset(
                                              "assets/icons/pin1.png",
                                              height: 2.6.h,
                                              color: Colors.white,
                                            ),
                                          ),
                                          SizedBox(width: 3.w),
                                          GestureDetector(
                                            onTap: () => deleteDeal(deal['id']),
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
                    );
                  }),
                  SizedBox(height: 12.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
