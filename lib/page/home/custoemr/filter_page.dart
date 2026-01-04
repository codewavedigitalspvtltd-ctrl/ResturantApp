import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/search.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class FilterPage extends StatefulWidget {
  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  final SearchFilterController controller = Get.find<SearchFilterController>();

  RangeValues _range = const RangeValues(0, 10000);
  String? selectedSort;

  final List<String> sortOptions = [
    "Low to High",
    "High to Low",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
          "Filters",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// APPLY
          gradientButton(
            "Apply",
            font: 15,
            txtColor: MyColors.white,
            ontap: () {
              controller.minPrice.value = _range.start;
              controller.maxPrice.value = _range.end;
              controller.applyFilters();
              Get.back();
            },
            width: 90,
            height: 5.6,
            radius: BorderRadius.circular(16),
            isColor: true,
            isGrediant: false,
            clr: MyColors.primary,
          ),

          SizedBox(height: 2.h),

          /// CLEAR
          gradientButton(
            "Clear",
            font: 15,
            txtColor: MyColors.primary,
            ontap: () {
              controller.clearFilters();
              Get.back();
            },
            width: 90,
            height: 5.6,
            radius: BorderRadius.circular(16),
            isColor: false,
            isGrediant: false,
            clr: MyColors.white,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// PRICE
            text_widget("Price", fontSize: 16.sp),
            SizedBox(height: 1.h),

            RangeSlider(
              activeColor: MyColors.primary,
              values: _range,
              inactiveColor: Colors.grey.shade300,
              min: 0,
              max: 10000,
              divisions: 100,
              labels: RangeLabels(
                "\$ ${_range.start.round()}",
                "\$ ${_range.end.round()}",
              ),
              onChanged: (val) {
                setState(() => _range = val);
              },
            ),

            SizedBox(height: 2.h),

            /// SORT
            DropdownButtonFormField<String>(
              focusColor: MyColors.primary,
              dropdownColor: Colors.white,
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
              hint: const Text("Sort"),
              value: selectedSort,
              items: sortOptions.map((e) {
                return DropdownMenuItem(
                  value: e,
                  child: Text(e),
                );
              }).toList(),
              onChanged: (val) {
                setState(() => selectedSort = val);
                controller.sortOrder.value =
                    val == "Low to High" ? "low_high" : "high_low";
              },
            ),
          ],
        ),
      ),
    );
  }
}
