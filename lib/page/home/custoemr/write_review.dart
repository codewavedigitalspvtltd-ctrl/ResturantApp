import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/services/order_flow.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class WriteReviewsPage extends StatefulWidget {
  final String orderId;
  final String restaurantId;
  final String restaurantName;
  final String userId; // current user

  const WriteReviewsPage({
    super.key,
    required this.orderId,
    required this.restaurantId,
    required this.restaurantName,
    required this.userId,
  });

  @override
  State<WriteReviewsPage> createState() => _WriteReviewsPageState();
}

class _WriteReviewsPageState extends State<WriteReviewsPage> {
  double _rating = 3;
  final TextEditingController _controller = TextEditingController();

  bool loading = false;

  Future<void> _submitReview() async {
    if (_controller.text.trim().isEmpty) {
      Get.snackbar("Error", "Please write a review.");
      return;
    }

    setState(() => loading = true);

    String reviewId = DateTime.now().millisecondsSinceEpoch.toString();

    final reviewData = {
      "reviewId": reviewId,
      "orderId": widget.orderId,
      "restaurantId": widget.restaurantId,
      "userId": widget.userId,
      "userName": currentUser.name,
      "rating": _rating,
      "reviewText": _controller.text.trim(),
      "createdAt": DateTime.now(),
    };

    try {
      /// -----------------------------
      /// 🔥 Save review
      /// -----------------------------
      await FirebaseFirestore.instance
          .collection("reviews")
          .doc(reviewId)
          .set(reviewData);

      /// -----------------------------
      /// 🔥 Mark order as reviewed
      /// -----------------------------
      await FirebaseFirestore.instance
          .collection("k_orders")
          .doc(widget.orderId)
          .update({"isReviewed": true});

      await OrderFlowService.createNotification(
        recipientUserId: widget.restaurantId,
        title: "New review received",
        body: "A customer reviewed ${widget.restaurantName.isEmpty ? 'your restaurant' : widget.restaurantName}.",
        type: "review",
        orderId: widget.orderId,
        restaurantId: widget.restaurantId,
        reviewId: reviewId,
      );

      setState(() => loading = false);

      /// -----------------------------
      /// 🔥 Success popup
      /// -----------------------------
      Get.snackbar("Success", "Review added successfully!",
          backgroundColor: Colors.green.shade600,
          colorText: Colors.white,
          duration: const Duration(seconds: 2));

      Get.back(); // go back to Order Detail
    } catch (e) {
      setState(() => loading = false);
      Get.snackbar("Error", "Something went wrong: $e",
          backgroundColor: Colors.red.shade600, colorText: Colors.white);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 17.0),
          child: onPress(
            ontap: () => Get.back(),
            child: Image.asset("assets/icons/back.png", height: 6.h),
          ),
        ),
        title: Text(
          "Add Review",
          style: GoogleFonts.plusJakartaSans(
            color: Colors.black,
            fontSize: 19.6.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 2.h),

              /// ⭐ STAR RATING
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF8E1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: RatingBar.builder(
                  initialRating: _rating,
                  minRating: 1,
                  itemCount: 5,
                  itemSize: 38,
                  allowHalfRating: false,
                  unratedColor: Colors.grey.shade300,
                  itemBuilder: (_, __) =>
                      const Icon(Icons.star, color: Colors.amber),
                  onRatingUpdate: (rating) => setState(() => _rating = rating),
                ),
              ),

              SizedBox(height: 5.h),

              /// ✍ REVIEW TEXT FIELD
              TextField(
                controller: _controller,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: "Write description here…",
                  hintStyle: GoogleFonts.plusJakartaSans(),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xffE5E3E3)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: MyColors.primary, width: 1.5),
                  ),
                ),
              ),

              SizedBox(height: 8.h),

              /// 🚀 SUBMIT BUTTON
              loading
                  ? Center(
                      child: CircularProgressIndicator(color: MyColors.primary))
                  : gradientButton(
                      "Add Review",
                      font: 15,
                      txtColor: MyColors.white,
                      ontap: _submitReview,
                      width: 90,
                      height: 5.6,
                      radius: BorderRadius.circular(16.0),
                      isColor: true,
                      isGrediant: false,
                      clr: MyColors.primary,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
