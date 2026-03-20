import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/models/food.dart';
import 'package:foodapp/page/home/custoemr/all_reviews.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class FoodDetailView extends StatefulWidget {
  final bool isEdit;
  final FoodItemModel item;

  const FoodDetailView({
    super.key,
    this.isEdit = false,
    required this.item,
  });

  @override
  State<FoodDetailView> createState() => _FoodDetailViewState();
}

class _FoodDetailViewState extends State<FoodDetailView> {
  bool _isLoading = true;
  List<bool> selectedChoices = [];

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
          selectedChoices =
              List.generate(widget.item.choices.length, (index) => false);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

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
          item.name.isNotEmpty ? item.name : "Food Detail",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 2.h),

                      // -------- Seller / Restaurant Header --------
                      Container(
                        width: Get.width,
                        decoration: BoxDecoration(
                          color: const Color(0xffFFF1CA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(50),
                                    child: FancyShimmerImage(
                                      imageUrl: currentUser.profileImg,
                                      height: 3.6.h,
                                      width: 3.6.h,
                                      boxFit: BoxFit.cover,
                                    ),
                                  ),
                                  SizedBox(width: 2.w),
                                  text_widget(
                                    currentUser.name,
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
                                      color: const Color(0xffFFC529),
                                      size: 1.9.h),
                                  SizedBox(width: 2.w),
                                  text_widget(
                                    "4.5",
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
                                        restaurantId: currentUser.id,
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
                      ),

                      SizedBox(height: 2.h),

                      // -------- Food Image --------
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: FancyShimmerImage(
                          imageUrl: item.imageUrl,
                          height: 28.h,
                          width: Get.width,
                          boxFit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: 3.h),

                      // -------- Food Info --------
                      Row(
                        children: [
                          Expanded(
                            child: text_widget(
                              item.name,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Image.asset("assets/icons/pin1.png", height: 4.h),
                        ],
                      ),
                      SizedBox(height: 1.h),

                      Row(
                        children: [
                          Image.asset("assets/icons/time.png", height: 2.h),
                          SizedBox(width: 1.4.w),
                          text_widget(
                            item.time.isNotEmpty ? item.time : "Not specified",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xff929090),
                          ),
                          const Spacer(),
                          Image.asset("assets/icons/del.png", height: 4.h),
                        ],
                      ),

                      SizedBox(height: 3.h),

                      // -------- Price --------
                      Row(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              text_widget(
                                "\$",
                                height: 2.2,
                                fontSize: 15.sp,
                                color: MyColors.primary1,
                                fontWeight: FontWeight.w600,
                              ),
                              text_widget(
                                item.price.toStringAsFixed(2),
                                fontSize: 23.sp,
                                color: MyColors.primary1,
                                fontWeight: FontWeight.bold,
                              ),
                            ],
                          ),
                          const Spacer(),
                        ],
                      ),

                      SizedBox(height: 2.5.h),

                      // -------- Description --------
                      text_widget(
                        item.description.isNotEmpty
                            ? item.description
                            : "No description available.",
                        fontSize: 15.sp,
                        color: const Color(0xff858992),
                      ),

                      SizedBox(height: 3.h),

                      // -------- Choices Section --------
                      text_widget(
                        "Included Items",
                        fontWeight: FontWeight.bold,
                        fontSize: 17.sp,
                      ),
                      SizedBox(height: 2.h),

                      if (item.choices.isEmpty)
                        Center(
                          child: text_widget(
                            "Nothing Found",
                            color: Colors.grey,
                            fontSize: 14.sp,
                          ),
                        )
                      else
                        Column(
                          children: List.generate(item.choices.length, (index) {
                            final choice = item.choices[index];
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 6.0),
                              child: Row(
                                children: [
                                  // choice image
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: choice['imageUrl'] != null &&
                                            choice['imageUrl']
                                                .toString()
                                                .isNotEmpty
                                        ? FancyShimmerImage(
                                            imageUrl: choice['imageUrl'],
                                            height: 5.6.h,
                                            width: 5.6.h,
                                            boxFit: BoxFit.cover,
                                          )
                                        : Image.asset("assets/icons/f1.png",
                                            height: 5.6.h),
                                  ),
                                  SizedBox(width: 3.w),

                                  // name
                                  Expanded(
                                    child: text_widget(
                                      choice['name'] ?? 'Unnamed',
                                      fontSize: 15.sp,
                                    ),
                                  ),

                                  // price
                                  // text_widget(
                                  //   "+\$${(choice['price'] ?? 0).toStringAsFixed(2)}",
                                  //   fontSize: 15.sp,
                                  // ),
                                  // widget.isEdit
                                  //     ? SizedBox(width: 2.w)
                                  //     : const SizedBox(),
                                  // widget.isEdit
                                  //     ? onPress(
                                  //         ontap: () {
                                  //           setState(() {
                                  //             selectedChoices[index] =
                                  //                 !selectedChoices[index];
                                  //           });
                                  //         },
                                  //         child: Image.asset(
                                  //           selectedChoices[index]
                                  //               ? "assets/icons/radio.png"
                                  //               : "assets/icons/radio1.png",
                                  //           height: 3.4.h,
                                  //         ),
                                  //       )
                                  //     : const SizedBox(),
                                ],
                              ),
                            );
                          }),
                        ),

                      SizedBox(height: 12.h),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
