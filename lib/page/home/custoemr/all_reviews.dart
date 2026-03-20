import 'package:flutter/material.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ReviewsPage extends StatefulWidget {
  const ReviewsPage({super.key});

  @override
  State<ReviewsPage> createState() => _ReviewsPageState();
}

class _ReviewsPageState extends State<ReviewsPage> {
  final TextEditingController _addressController = TextEditingController();
  final String _selectedDistance = '10 km';
  final List<String> _distances = ['5 km', '10 km', '20 km', '50 km'];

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
                ontap: () {
                  Get.back();
                },
                child: Image.asset(
                  "assets/icons/back.png",
                  height: 6.h,
                )),
          ),
          title: Text("Reviews",
              style: GoogleFonts.plusJakartaSans(
                  color: Colors.black,
                  fontSize: 19.6.sp,
                  fontWeight: FontWeight.w600)),
          centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Summary Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Rating Box
                  Container(
                    height: 120,
                    width: 120,
                    decoration: BoxDecoration(
                      color: const Color(0xffFF9228).withOpacity(0.10),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "4.9",
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "/ 5",
                          style: GoogleFonts.plusJakartaSans(
                              fontSize: 14, color: Colors.grey),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "750 reviews",
                          style: GoogleFonts.plusJakartaSans(
                              fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),

                  // Rating bars
                  Expanded(
                    child: Column(
                      children: [
                        _buildRatingBar(5, 500),
                        _buildRatingBar(4, 100),
                        _buildRatingBar(3, 75),
                        _buildRatingBar(2, 50),
                        _buildRatingBar(1, 25),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Review Card
              ...List.generate(5, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10.0),
                  child: Card(
                    elevation: 0,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: Color(0xffEEEEEE)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Profile Row
                          Row(
                            children: [
                              const CircleAvatar(
                                radius: 22,
                                backgroundImage: NetworkImage(
                                  "https://randomuser.me/api/portraits/men/32.jpg",
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Adams Gills",
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Row(
                                    children: List.generate(5, (index) {
                                      return Icon(
                                        index < 4 ? Icons.star : Icons.star,
                                        color: index < 4
                                            ? Colors.amber
                                            : const Color(0xffCCCCCC),
                                        size: 18,
                                      );
                                    }),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s...",
                            style: GoogleFonts.plusJakartaSans(
                                fontSize: 13, color: Colors.black87),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  // Helper for star rating bars
  Widget _buildRatingBar(int stars, int count) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Row(
            children: List.generate(
              5,
              (index) => Icon(
                index < stars ? Icons.star : Icons.star_border,
                size: 16,
                color: Colors.amber,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: LinearProgressIndicator(
              value: count / 500, // adjust based on max
              color: Colors.amber,
              backgroundColor: Colors.grey.shade200,
              minHeight: 6,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            "$count",
            style: GoogleFonts.plusJakartaSans(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
