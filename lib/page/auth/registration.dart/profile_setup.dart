import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/registration.dart/add_deal.dart';
import 'package:foodapp/page/auth/registration.dart/add_item.dart';
import 'package:foodapp/page/home/resturant/resturant_nav.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ProfileSetup extends StatefulWidget {
  const ProfileSetup({super.key});

  @override
  State<ProfileSetup> createState() => _ProfileSetupState();
}

class _ProfileSetupState extends State<ProfileSetup> {
  int selectedIndeex = 0;
  // LatLng selectedLatLng = const LatLng(21.4858, 39.1925); // Default Jeddah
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
        backgroundColor: Colors.white,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: selectedIndeex == 2 || selectedIndeex == 3
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  gradientButton(
                    "Add New Item",
                    font: 15,
                    txtColor: MyColors.white,
                    ontap: () {
                      selectedIndeex == 2
                          ? Get.to(const AddItem())
                          : Get.to(const AddDeal());
                    },
                    width: 90,
                    height: 5.6,
                    radius: BorderRadius.circular(16.0),
                    isColor: true,
                    isGrediant: false,
                    clr: MyColors.primary1,
                  ),
                  SizedBox(height: 2.h),
                  gradientButton(
                    selectedIndeex == 2 ? "Next" : "Save",
                    font: 15,
                    txtColor: MyColors.white,
                    ontap: () {
                      selectedIndeex == 3
                          ? Get.offAll(const BottomNavRes())
                          : setState(() {
                              selectedIndeex = 3;
                            });
                    },
                    width: 90,
                    height: 5.6,
                    radius: BorderRadius.circular(16.0),
                    isColor: true,
                    isGrediant: false,
                    clr: MyColors.primary,
                  ),
                  SizedBox(height: 2.h),
                  selectedIndeex == 2
                      ? gradientButton(
                          "Add Later",
                          font: 15,
                          txtColor: MyColors.primary,
                          ontap: () {
                            setState(() {
                              selectedIndeex = 3;
                            });
                          },
                          width: 90,
                          height: 5.6,
                          radius: BorderRadius.circular(16.0),
                          isColor: false,
                          isGrediant: false,
                          clr: MyColors.white,
                        )
                      : const SizedBox(),
                ],
              )
            : const SizedBox(),
        appBar: AppBar(
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          backgroundColor: Colors.white,
          elevation: 0,
          leadingWidth: 14.w,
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
          title: text_widget(
            "Profile",
            fontSize: 19.6.sp,
            fontWeight: FontWeight.w600,
          ),
          centerTitle: true,
          actions: [
            LanguageDropdown(bColors: MyColors.primary1),
            SizedBox(width: 4.w),
          ],
        ),
        body: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2.h),
                Image.asset(
                  selectedIndeex == 0
                      ? "assets/icons/st1.png"
                      : selectedIndeex == 1
                          ? "assets/icons/st2.png"
                          : selectedIndeex == 2
                              ? "assets/icons/st3.png"
                              : "assets/icons/st4.png",
                ),
                SizedBox(height: 3.h),
                selectedIndeex == 0
                    ? page1()
                    : selectedIndeex == 1
                        ? page2()
                        : selectedIndeex == 2
                            ? page3()
                            : page4(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  page1() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.asset("assets/icons/log.png", height: 17.h)),
            SizedBox(height: 4.h),
            textFieldWithPrefixSuffuxIconAndHintText(
              currentUser.name,
              fillColor: Colors.white,
              mainTxtColor: Colors.black,
              radius: 12,
              padd: 16,
              bColor: const Color(0xffE6E6E6),
              hintColor: const Color(0xff868686),
              pColor: MyColors.primary1,
            ),
            SizedBox(height: 4.h),
            Image.asset("assets/icons/upl.png"),
            SizedBox(height: 7.h),
            gradientButton(
              "Next",
              font: 15,
              txtColor: MyColors.white,
              ontap: () {
                setState(() {
                  selectedIndeex = 1;
                });
              },
              width: 90,
              height: 5.6,
              radius: BorderRadius.circular(16.0),
              isColor: true,
              isGrediant: false,
              clr: MyColors.primary,
            ),
            SizedBox(height: 2.h),
            gradientButton(
              "Add Later",
              font: 15,
              txtColor: MyColors.primary,
              ontap: () {
                setState(() {
                  selectedIndeex = 1;
                });
              },
              width: 90,
              height: 5.6,
              radius: BorderRadius.circular(16.0),
              isColor: false,
              isGrediant: false,
              clr: MyColors.white,
            ),
          ],
        ),
      ),
    );
  }

  page2() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: SizedBox(
                    height: 50.h, // responsive height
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
                      child: textFieldWithPrefixSuffuxIconAndHintText(
                        'Enter Here'.tr,
                        fillColor: Colors.white,
                        mainTxtColor: Colors.black,
                        radius: 12,
                        padd: 16,
                        bColor: const Color(0xffE6E6E6),
                        hintColor: const Color(0xff868686),
                        pColor: MyColors.primary1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 7.h),
            gradientButton(
              "Next",
              font: 15,
              txtColor: MyColors.white,
              ontap: () {
                setState(() {
                  selectedIndeex = 2;
                });
              },
              width: 90,
              height: 5.6,
              radius: BorderRadius.circular(16.0),
              isColor: true,
              isGrediant: false,
              clr: MyColors.primary,
            ),
            SizedBox(height: 2.h),
            gradientButton(
              "Add Later",
              font: 15,
              txtColor: MyColors.primary,
              ontap: () {
                setState(() {
                  selectedIndeex = 2;
                });
              },
              width: 90,
              height: 5.6,
              radius: BorderRadius.circular(16.0),
              isColor: false,
              isGrediant: false,
              clr: MyColors.white,
            ),
          ],
        ),
      ),
    );
  }

  page3() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Column(
                  children: [
                    Image.asset("assets/icons/fries.png", height: 6.4.h),
                    SizedBox(height: 1.h),
                    text_widget(
                      "Fries",
                      fontSize: 15.3.sp,
                      color: const Color(0xff929090),
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
                SizedBox(width: 4.w),
                Column(
                  children: [
                    Image.asset("assets/icons/pizza.png", height: 6.4.h),
                    SizedBox(height: 1.h),
                    text_widget(
                      "Pizza",
                      fontSize: 15.3.sp,
                      color: const Color(0xff929090),
                      fontWeight: FontWeight.w400,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 2.h),
            SizedBox(
              height: 30.h,
              child: GridView(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 columns
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.8,
                  mainAxisSpacing: 10,
                ),
                children: List.generate(2, (index) {
                  return Padding(
                    padding: const EdgeInsets.all(3.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: MyColors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(
                                0, 3), // changes position of shadow
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                            child: Image.asset(
                              "assets/icons/food.png",
                              height: 14.h,
                              width: Get.width,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(height: 1.h),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  text_widget(
                                    "Food Name Here",
                                    fontSize: 14.sp,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  const Spacer(),
                                  Row(
                                    children: [
                                      Image.asset(
                                        "assets/icons/time.png",
                                        height: 1.7.h,
                                      ),
                                      SizedBox(width: 1.w),
                                      text_widget(
                                        "10-15 mins",
                                        fontSize: 13.sp,
                                        color: const Color(0xff929090),
                                      ),
                                      const Spacer(),
                                      Image.asset(
                                        "assets/icons/pin1.png",
                                        height: 2.2.h,
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  Row(
                                    children: [
                                      text_widget(
                                        "\$10.35",
                                        fontSize: 14.sp,
                                        color: MyColors.primary1,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      const Spacer(),
                                      Image.asset(
                                        "assets/icons/del.png",
                                        height: 2.2.h,
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  page4() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...List.generate(2, (index) {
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
                      Image.asset("assets/images/pizza.png"),
                      SizedBox(height: 0.4.h),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12.0, vertical: 12),
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                text_widget(
                                  "Deal Name Here",
                                  fontSize: 17.5.sp,
                                  color: MyColors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                                SizedBox(height: 0.9.h),
                                text_widget(
                                  "Chicken, Cheese and pineapple",
                                  fontSize: 14.sp,
                                  color: MyColors.white,
                                  fontWeight: FontWeight.w400,
                                ),
                              ],
                            ),
                            const Spacer(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                text_widget(
                                  "\$10.35",
                                  fontSize: 17.5.sp,
                                  color: MyColors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                                SizedBox(height: 0.9.h),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/icons/pin1.png",
                                      height: 2.6.h,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 2.w),
                                    Image.asset(
                                      "assets/icons/del.png",
                                      height: 2.6.h,
                                      color: Colors.white,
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
            })
          ],
        ),
      ),
    );
  }
}
