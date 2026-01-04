import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/home/custoemr/user_nav.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class PickLocation extends StatefulWidget {
  const PickLocation({super.key});

  @override
  State<PickLocation> createState() => _PickLocationState();
}

class _PickLocationState extends State<PickLocation> {
  late GoogleMapController _mapController;
  LatLng selectedLatLng = const LatLng(31.5204, 74.3587); // default Lahore :)

  Future<void> _setMapStyle() async {
    String style = await rootBundle.loadString('assets/map_style.json');
    _mapController.setMapStyle(style);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: [
            GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox(
                  height: Get.height, // responsive height
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: selectedLatLng,
                      zoom: 12,
                    ),
                    myLocationEnabled: false,
                    myLocationButtonEnabled: false,
                    zoomControlsEnabled: false,
                    onTap: (latLng) {
                      setState(() => selectedLatLng = latLng);
                    },
                    onMapCreated: (controller) {
                      _mapController = controller;
                      _setMapStyle(); // apply style after map is created
                    },
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Align(
                child: Image.asset("assets/icons/pin.png", height: 13.h),
              ),
            ),
            Positioned.fill(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(22.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      textFieldWithPrefixSuffuxIconAndHintText(
                        'Enter Here'.tr,
                        fillColor: Colors.white,
                        mainTxtColor: Colors.black,
                        radius: 12,
                        padd: 16,
                        bColor: const Color(0xffE6E6E6),
                        hintColor: const Color(0xff868686),
                        pColor: MyColors.primary1,
                      ),
                      SizedBox(height: 3.h),
                      gradientButton(
                        "Add Location",
                        font: 15,
                        txtColor: MyColors.white,
                        ontap: () {
                          Get.offAll(const BottomNavUser());
                        },
                        width: 90,
                        height: 5.6,
                        radius: BorderRadius.circular(16.0),
                        isColor: true,
                        isGrediant: false,
                        clr: MyColors.primary,
                      ),
                      SizedBox(height: 3.h),
                    ],
                  ),
                ),
              ),
            ),
            Positioned.fill(
                child: Align(
              alignment: Alignment.topCenter,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22.0),
                  child: Row(
                    children: [
                      InkWell(
                          onTap: () {
                            Get.back();
                          },
                          child: Image.asset("assets/icons/back.png",
                              height: 5.h)),
                      Image.asset(
                        "assets/icons/back.png",
                        height: 5.h,
                        color: Colors.transparent,
                      ),
                      const Spacer(),
                      text_widget(
                        "Location",
                        fontSize: 19.6.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      const Spacer(),
                      LanguageDropdown(bColors: MyColors.primary1),
                    ],
                  ),
                ),
              ),
            ))
          ],
        ),
      ),
    );
  }
}

class CategorySelector extends StatefulWidget {
  const CategorySelector({super.key});

  @override
  State<CategorySelector> createState() => _CategorySelectorState();
}

class _CategorySelectorState extends State<CategorySelector> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> categories = [
    {"name": "Fries", "image": "assets/images/s1.png"},
    {"name": "Pizza", "image": "assets/images/s2.png"},
    {"name": "Burger", "image": "assets/images/s3.png"},
    {"name": "Drinks", "image": "assets/images/s4.png"},
    {"name": "Fruits", "image": "assets/images/s5.png"},
    {"name": "Snacks", "image": "assets/images/s1.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 15.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final item = categories[index];
          final bool isSelected = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected ? MyColors.primary1 : Colors.transparent,
                borderRadius: BorderRadius.circular(isSelected ? 50 : 40),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: MyColors.primary1.withOpacity(0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        )
                      ]
                    : [],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 27,
                    backgroundColor:
                        isSelected ? Colors.white : const Color(0xffFFF1CA),
                    child: Image.asset(item["image"], height: 6.h),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item["name"],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? Colors.white : Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
