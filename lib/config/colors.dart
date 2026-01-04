import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class MyColors {
  static Color white = Colors.white;
  static Color primary = const Color(0xffFF5A27);
  static Color primary1 = const Color(0xffFF5A27);
  static Color primary2 = const Color(0XFF6eaf25);

  static Color black = const Color(0xff3C3C3C);
  static Color cyan = const Color(0xff6CE5E7);
  static Color background = const Color(0xffF9F9F9);
  static Color grey = const Color(0xff262626);
  static Color txtclr1 = const Color(0xffC65200);
  static Color txtclr2 = const Color(0xff929292);
  static Color navColor = const Color(0xffFA9A55).withOpacity(0.15);
}

List<String> generateArray(String name, [bool subSearch = false]) {
  name = name.toLowerCase();
  List<String> list = [];
  for (int i = 0; i < name.length; i++) {
    list.add(name.substring(0, i + 1));
  }
  if (subSearch) {
    for (String test in name.split(' ')) {
      for (int i = 0; i < test.length; i++) {
        list.add(test.substring(0, i + 1));
      }
    }
  }
  return list;
}

int userType = 1;
String appLanguage = 'en';

// UserModel currentUser = UserModel();
// // MiniUserModel currentMiniUser = MiniUserModel();
// String kGoogleApiKey = GetPlatform.isAndroid
//     ? "AIzaSyCYDi_pDXcK5MwffAeTqIWZi1RiOK_47d4"
//     : "AIzaSyCtEDCykUDeCa7QkT-LK63xQ7msSXNZoq0";

Widget buildSkeleton() {
  return SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _skeletonBox(
              height: 120, width: double.infinity, radius: 12), // banner
          const SizedBox(height: 20),
          _skeletonBox(height: 20, width: 180), // title
          const SizedBox(height: 10),
          _skeletonRow(), // rating row
          const SizedBox(height: 20),
          _skeletonBox(
              height: 200, width: double.infinity, radius: 12), // food image
          const SizedBox(height: 20),
          _skeletonRow(), // price row
          const SizedBox(height: 20),
          _skeletonBox(
              height: 60, width: double.infinity, radius: 12), // description
          const SizedBox(height: 20),
          _skeletonRow(), // add-ons
          const SizedBox(height: 20),
          _skeletonBox(
              height: 50, width: double.infinity, radius: 25), // button
        ],
      ),
    ),
  );
}

/// 🔹 Skeleton box widget
Widget _skeletonBox(
    {double height = 16, double width = double.infinity, double radius = 8}) {
  return Shimmer.fromColors(
    baseColor: Colors.grey.shade300,
    highlightColor: Colors.grey.shade100,
    child: Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    ),
  );
}

/// 🔹 Skeleton row widget
Widget _skeletonRow() {
  return Row(
    children: [
      _skeletonBox(height: 20, width: 80),
      const SizedBox(width: 15),
      _skeletonBox(height: 20, width: 60),
      const SizedBox(width: 15),
      Expanded(child: _skeletonBox(height: 20, width: double.infinity)),
    ],
  );
}
