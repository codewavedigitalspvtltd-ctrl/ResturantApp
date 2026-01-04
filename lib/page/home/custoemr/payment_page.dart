import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/custoemr/add_new_card.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:roundcheckbox/roundcheckbox.dart';

// class PayNow extends StatefulWidget {
//   const PayNow({super.key});

//   @override
//   State<PayNow> createState() => _PayNowState();
// }

// class _PayNowState extends State<PayNow> {
//   int selectedIndex = 0;

//   final List<String> assetPaths = [
//     'assets/images/pa1.png',
//     'assets/images/pa2.png',
//     'assets/images/pa3.png',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         FocusManager.instance.primaryFocus?.unfocus();
//       },
//       child: Scaffold(
//         resizeToAvoidBottomInset: false,
//         floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//         floatingActionButton: const Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [],
//         ),
//         backgroundColor: Colors.white,
//         appBar: AppBar(
//           foregroundColor: Colors.white,
//           surfaceTintColor: Colors.white,
//           leading: Padding(
//             padding: const EdgeInsets.only(left: 17.0),
//             child: onPress(
//                 ontap: () {
//                   Get.back();
//                 },
//                 child: Image.asset(
//                   "assets/icons/back.png",
//                   height: 6.h,
//                 )),
//           ),
//           title: Text(
//             'Pay Now',
//             style: GoogleFonts.plusJakartaSans(
//               fontWeight: FontWeight.bold,
//               color: Colors.black,
//               fontSize: 18.6.sp,
//             ),
//           ),
//           backgroundColor: Colors.white,
//           elevation: 0,
//         ),
//         body: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(24.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(height: 1.5.h),
//                 text_widget(
//                   "Select Payment Method",
//                   fontWeight: FontWeight.w600,
//                   fontSize: 16.sp,
//                 ),
//                 SizedBox(height: 2.h),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: List.generate(assetPaths.length, (index) {
//                     final isSelected = selectedIndex == index;
//                     return Expanded(
//                       child: GestureDetector(
//                         onTap: () => setState(() => selectedIndex = index),
//                         child: AnimatedContainer(
//                           duration: const Duration(milliseconds: 200),
//                           margin: const EdgeInsets.symmetric(horizontal: 8),
//                           padding: const EdgeInsets.all(15),
//                           // height: 50,
//                           // width: 80,
//                           decoration: BoxDecoration(
//                             color: const Color(0xFFF9F9F9),
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(
//                               color: isSelected
//                                   ? Colors.orange
//                                   : Colors.transparent,
//                               width: 1.5,
//                             ),
//                             boxShadow: [
//                               if (isSelected)
//                                 BoxShadow(
//                                   color: Colors.orange.withOpacity(0.2),
//                                   blurRadius: 6,
//                                   offset: const Offset(0, 2),
//                                 ),
//                             ],
//                           ),
//                           child: Image.asset(
//                             assetPaths[index],
//                             // fit: BoxFit.contain,
//                             height: 20,
//                             width: 10,
//                           ),
//                         ),
//                       ),
//                     );
//                   }),
//                 ),
//                 SizedBox(height: 3.h),
//                 text_widget(
//                   "Save Card",
//                   fontSize: 16.4.sp,
//                   fontWeight: FontWeight.w600,
//                 ),
//                 SizedBox(height: 0.5.h),
//                 text_widget(
//                   "You have 2 credit cards",
//                   color: Colors.grey,
//                   fontSize: 14.6.sp,
//                 ),
//                 SizedBox(height: 1.5.h),
//                 SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: Row(
//                     children: [
//                       Image.asset("assets/images/card1.png", height: 20.h),
//                       SizedBox(width: 2.w),
//                       Image.asset("assets/images/card1.png", height: 20.h),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 2.5.h),
//                 onPress(
//                   ontap: () {
//                     Get.to(const AddNewCard());
//                   },
//                   child: text_widget(
//                     "+ Add New Card",
//                     color: MyColors.primary,
//                     decoration: TextDecoration.underline,
//                     fontSize: 14.6.sp,
//                   ),
//                 ),
//                 SizedBox(height: 3.6.h),
//                 text_widget(
//                   "Pay Now",
//                   fontWeight: FontWeight.bold,
//                   fontSize: 17.sp,
//                 ),
//                 SizedBox(height: 3.h),
//                 Row(
//                   children: [
//                     text_widget("Employee", fontSize: 15.6.sp),
//                     const Spacer(),
//                     text_widget("William Jack", fontSize: 15.6.sp),
//                   ],
//                 ),
//                 SizedBox(height: 3.h),
//                 Row(
//                   children: [
//                     text_widget("License", fontSize: 15.6.sp),
//                     const Spacer(),
//                     text_widget("Office", fontSize: 15.6.sp),
//                   ],
//                 ),
//                 SizedBox(height: 1.5.h),
//                 const Divider(thickness: 0.7),
//                 SizedBox(height: 1.5.h),
//                 Row(
//                   children: [
//                     text_widget(
//                       "Total",
//                       fontSize: 16.4.sp,
//                       fontWeight: FontWeight.w600,
//                     ),
//                     const Spacer(),
//                     text_widget(
//                       "\$23.00",
//                       fontSize: 16.4.sp,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: 6.h),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 0.0),
//                   child: SizedBox(
//                     width: 100.w,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         showDialog(
//                           context: context,
//                           builder: (context) => const DonePayment(),
//                         );
//                       },
//                       style: ElevatedButton.styleFrom(
//                         elevation: 0,
//                         backgroundColor: MyColors.primary,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                       ),
//                       child: Text(
//                         "Pay Now",
//                         style: GoogleFonts.plusJakartaSans(
//                           fontSize: 16,
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 2.h),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 0.0),
//                   child: SizedBox(
//                     width: 100.w,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         showDialog(
//                           context: context,
//                           builder: (context) => const DonePayment(),
//                         );
//                       },
//                       style: ElevatedButton.styleFrom(
//                         elevation: 0,
//                         backgroundColor: MyColors.primary1,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                       ),
//                       child: Text(
//                         "Pay Through Cash",
//                         style: GoogleFonts.plusJakartaSans(
//                           fontSize: 16,
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 15.h),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

class DonePayment extends StatefulWidget {
  final double total;
  final String method;
  final DateTime date;

  const DonePayment({
    super.key,
    required this.total,
    required this.method,
    required this.date,
  });

  @override
  State<DonePayment> createState() => _DonePaymentState();
}

class _DonePaymentState extends State<DonePayment> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // wait 3 seconds, then show new popup
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pop(context);
      showDialog(
        context: context,
      builder: (context) => DonePayment1(total: widget.total),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.back(),
      child: Stack(
        children: [
          Positioned.fill(
              child: Align(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
              // height: 30.h,
              width: 83.w,
              decoration: BoxDecoration(
                  color: const Color(0xffFFFFFF),
                  borderRadius: BorderRadius.circular(20)),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 3.h),
                      Center(
                          child: text_widget(
                        "Great",
                        color: MyColors.primary1,
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                      )),
                      SizedBox(height: 1.h),
                      text_widget(
                        "Payment Success",
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          text_widget(
                            "Payment Mode",
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff757575),
                            fontSize: 15.sp,
                          ),
                          const Spacer(),
                         text_widget(
  widget.method,
  fontWeight: FontWeight.w400,
  fontSize: 15.sp,
),
                        ],
                      ),
                      SizedBox(height: 2.h),
                      Row(
                        children: [
                          text_widget(
                            "Total Amount",
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff757575),
                            fontSize: 15.sp,
                          ),
                          const Spacer(),
                         text_widget(
  "\$${widget.total.toStringAsFixed(2)}",
  fontWeight: FontWeight.w400,
  fontSize: 15.sp,
),
                        ],
                      ),
                      SizedBox(height: 2.h),
                      Row(
                        children: [
                          text_widget(
                            "Pay Date",
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff757575),
                            fontSize: 15.sp,
                          ),
                          const Spacer(),
                         text_widget(
  DateFormat("MMM dd, yyyy").format(widget.date),
  fontWeight: FontWeight.w400,
  fontSize: 15.sp,
),
                        ],
                      ),
                      SizedBox(height: 2.h),
                      Row(
                        children: [
                          text_widget(
                            "Pay Time",
                            fontWeight: FontWeight.w400,
                            color: const Color(0xff757575),
                            fontSize: 15.sp,
                          ),
                          const Spacer(),
                         text_widget(
  DateFormat("hh:mm a").format(widget.date),
  fontWeight: FontWeight.w400,
  fontSize: 15.sp,
),
                        ],
                      ),
                      SizedBox(height: 3.h),
                      const Divider(
                        thickness: 0.7,
                      ),
                      SizedBox(height: 3.h),
                      Center(
                          child: text_widget(
                        "Total Pay",
                        color: const Color(0xff757575),
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                      )),
                      SizedBox(height: 1.h),
                      Center(
                          child: text_widget(
                        "\$23.00",
                        color: MyColors.primary1,
                        fontWeight: FontWeight.w600,
                        fontSize: 20.sp,
                      )),
                    ],
                  ),
                  Positioned.fill(
                    top: -8.h,
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Image.asset(
                        'assets/images/done.png',
                        height: 9.h,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}

class DonePayment1 extends StatelessWidget {
  final double total;

  const DonePayment1({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.back(),
      child: Stack(
        children: [
          Positioned.fill(
              child: Align(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
              // height: 30.h,
              width: 83.w,
              decoration: BoxDecoration(
                  color: const Color(0xffFFFFFF),
                  borderRadius: BorderRadius.circular(20)),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 3.h),
                      Center(
                          child: text_widget(
                        "Great",
                        color: MyColors.primary1,
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                      )),
                      SizedBox(height: 1.h),
                      text_widget(
                        "Order Placed",
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 3.h),
                      const Divider(
                        thickness: 0.7,
                      ),
                      SizedBox(height: 3.h),
                      Center(
                          child: text_widget(
                        "Total Pay",
                        color: const Color(0xff757575),
                        fontWeight: FontWeight.w500,
                        fontSize: 15.sp,
                      )),
                      SizedBox(height: 1.h),
                      Center(
                          child: text_widget(
      "\$${total.toStringAsFixed(2)}",
      color: MyColors.primary1,
      fontWeight: FontWeight.w600,
      fontSize: 20.sp,
    )),
                    ],
                  ),
                  Positioned.fill(
                    top: -8.h,
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Image.asset(
                        'assets/images/done.png',
                        height: 9.h,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}
