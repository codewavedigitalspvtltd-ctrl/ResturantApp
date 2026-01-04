import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/search.dart';
import 'package:foodapp/page/auth/registration.dart/deal_detail.dart';
import 'package:foodapp/page/home/custoemr/user_fodd_Detail.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'filter_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final SearchFilterController controller = Get.find<SearchFilterController>();

  int _selectedIndex = -1;

  final List<String> _options = [
    'Burger',
    'Pizza',
    'Sandwich',
    'Fries',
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
          "Search",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔍 SEARCH FIELD
            textFieldWithPrefixSuffuxIconAndHintText(
              'Search here...',
              isPrefix: true,
              prefixIcon: "assets/icons/s1.png",
              isSuffix: true,
              suffixIcon: "assets/images/filter.png",
              fillColor: Colors.white,
              radius: 30,
              padd: 16,
              bColor: const Color(0xffE5E3E3),
              hintColor: const Color(0xff868686),
              mainTxtColor: Colors.black,
              onChanged: (val) {
                controller.searchText.value = val;
                controller.applyFilters();
              },
              onSuffixTap: () {
                Get.to(() => const FilterPage());
              },
            ),
            SizedBox(height: 3.h),

            /// 🔹 RECENT KEYWORDS
            text_widget(
              "Filter Categories",
              fontWeight: FontWeight.w600,
              fontSize: 18.sp,
            ),
            SizedBox(height: 1.4.h),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(_options.length, (index) {
                  final isSelected = _selectedIndex == index;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      // color: Colors.white,
                      label: Text(_options[index]),
                      selected: isSelected,
                      showCheckmark: false,
                      selectedColor: MyColors.primary1,
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                      shape: StadiumBorder(
                        side: BorderSide(
                          color: isSelected
                              ? Colors.transparent
                              : const Color(0xffEDEDED),
                        ),
                      ),
                      onSelected: (_) {
                        setState(() => _selectedIndex = index);
                        controller.category.value = _options[index];
                        controller.applyFilters();
                      },
                    ),
                  );
                }),
              ),
            ),

            SizedBox(height: 3.h),

            /// 🔹 DEALS RESULT
            text_widget(
              "Deals for you",
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 2.h),

            Obx(() {
              if (controller.filteredDeals.isEmpty) {
                return const Text("No deals found");
              }

              return Column(
                children: controller.filteredDeals.map((deal) {
                  return ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        deal['imageUrl'],
                        width: 55,
                        height: 55,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.image_not_supported),
                      ),
                    ),
                    title: text_widget(deal['name']),
                    subtitle: text_widget("\$${deal['price']}"),
                    onTap: () {
                      Get.to(DealDetailView(dealId: deal['id']));
                    },
                  );
                }).toList(),
              );
            }),

            SizedBox(height: 4.h),

            /// 🔹 ITEMS RESULT
            text_widget(
              "Items",
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 2.h),

            Obx(() {
              if (controller.filteredItems.isEmpty) {
                return const Text("No items found");
              }

              return Column(
                children: controller.filteredItems.map((item) {
                  return ListTile(
                    onTap: () {
                      Get.to(() => UserFoodDetailView(
                            isEdit: true,
                            foodId: item['id'],
                          ));
                    },
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        item['imageUrl'],
                        width: 55,
                        height: 55,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.image_not_supported),
                      ),
                    ),
                    title: text_widget(item['name']),
                    subtitle: text_widget("\$${item['price']}"),
                  );
                }).toList(),
              );
            }),
          ],
        ),
      ),
    );
  }
}
