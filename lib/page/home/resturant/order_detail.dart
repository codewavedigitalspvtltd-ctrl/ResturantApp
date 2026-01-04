import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/resturant/order_detail_view.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class OrderDetail extends StatefulWidget {
  final String orderId;          // 👈 ADD THIS
  final bool isOnline;
  final bool isDelivered;
  final Map<String, dynamic>? data;

  const OrderDetail({
    super.key,
    required this.orderId,        // 👈 MAKE REQUIRED
    this.isOnline = false,
    this.isDelivered = false,
    this.data,
  });



  @override
  State<OrderDetail> createState() => _OrderDetailState();
}

class _OrderDetailState extends State<OrderDetail> {
  @override
  Widget build(BuildContext context) {
    final order = widget.data ?? {}; // fallback empty

    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      /// ================================
      /// 🔥 ACTION BUTTONS (Restaurant Side)
      /// ================================
      floatingActionButton: widget.isDelivered
          ? gradientButton(
              "Order Delivered",
              font: 15,
              txtColor: const Color(0xffFFB823),
              ontap: () {},
              width: 60,
              height: 5.6,
              radius: BorderRadius.circular(16),
              isColor: true,
              isGrediant: false,
              clr: const Color(0xffFFF1CA),
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                gradientButton(
                  "Order Ready",
                  font: 15,
                  txtColor: widget.isOnline
                      ? const Color(0xffFFB823)
                      : Colors.white,
                  ontap: () {},
                  width: widget.isOnline ? 60 : 90,
                  height: 5.6,
                  radius: BorderRadius.circular(16),
                  isColor: true,
                  isGrediant: false,
                  clr: widget.isOnline
                      ? const Color(0xffFFF1CA)
                      : MyColors.primary1,
                ),
                SizedBox(height: 2.h),
                gradientButton(
                  "Mark Order Complete",
                  font: 15,
                  txtColor: Colors.white,
                  ontap: () {},
                  width: 90,
                  height: 5.6,
                  radius: BorderRadius.circular(16),
                  isColor: true,
                  isGrediant: false,
                  clr: MyColors.primary,
                ),
              ],
            ),

      /// ================================
      /// 🔥 APPBAR
      /// ================================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 14.w,
        leading: Padding(
          padding: const EdgeInsets.only(left: 17),
          child: onPress(
            ontap: () => Get.back(),
            child: Image.asset("assets/icons/back.png", height: 6.h),
          ),
        ),
        title: text_widget(
          "Order Details",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),

      /// ================================
      /// 🔥 BODY
      /// ================================
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 2.h),

              /// ================================
              /// 🔥 Order ID + Total Price
              /// ================================
              Row(
                children: [
                  text_widget(
                    "#${order["orderId"] ?? "23908324"}",
                    fontWeight: FontWeight.w600,
                    color: MyColors.primary,
                  ),
                  const Spacer(),
                  text_widget(
                    "\$${order["total"] ?? "10.35"}",
                    fontWeight: FontWeight.w600,
                    color: MyColors.primary1,
                  ),
                ],
              ),

              SizedBox(height: 1.h),

              /// ================================
              /// 🔥 Time Ago + User Name
              /// ================================
              Row(
                children: [
                  text_widget(
                    order["timeAgo"] ?? "Order 30 min ago",
                    fontSize: 13.5.sp,
                  ),
                  const Spacer(),
                  Image.asset("assets/icons/dp.png", height: 2.h),
                  SizedBox(width: 0.8.w),
                  text_widget(
                    order["userName"] ?? "John Deo",
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff929090),
                  ),
                ],
              ),

              SizedBox(height: 3.h),

              /// ================================
              /// 🔥 Payment Method Icon
              /// ================================
              Image.asset(
                widget.isOnline
                    ? "assets/icons/onbtn.png"
                    : "assets/icons/pcbtn.png",
              ),

              SizedBox(height: 3.h),

              /// ================================
              /// 🔥 ORDER ITEMS
              /// ================================
              ...List.generate(
                (order["items"]?.length ?? 2),
                (index) {
                  final item = order["items"]?[index];

                  return onPress(
                    ontap: () {
                      Get.to(
                        OrderDetailView(isReview: widget.isOnline),
                      );
                    },
                    child: Padding(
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
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              Image.asset(
                                "assets/icons/salad.png",
                                height: 10.h,
                              ),
                              SizedBox(width: 3.w),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    /// Food Name
                                    Row(
                                      children: [
                                        text_widget(
                                          item?["name"] ??
                                              "Food Name Here",
                                          fontSize: 15.6.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        const Spacer(),
                                      ],
                                    ),

                                    SizedBox(height: 1.2.h),

                                    /// Chef / Cook + Price
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/icons/dp.png",
                                          height: 2.h,
                                        ),
                                        SizedBox(width: 0.8.w),
                                        text_widget(
                                          "john Deo",
                                          fontSize: 13.sp,
                                          color: const Color(0xff929090),
                                        ),
                                        const Spacer(),
                                        text_widget(
                                          "\$${item?["price"] ?? "10.35"}",
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                          color: MyColors.primary1,
                                        ),
                                      ],
                                    ),

                                    SizedBox(height: 1.2.h),

                                    /// Time
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/icons/time.png",
                                          height: 2.h,
                                        ),
                                        SizedBox(width: 0.8.w),
                                        text_widget(
                                          "10-15 mins",
                                          fontSize: 13.7.sp,
                                          color: const Color(0xff929090),
                                        ),
                                        const Spacer(),
                                      ],
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 12.h),
            ],
          ),
        ),
      ),
    );
  }
}