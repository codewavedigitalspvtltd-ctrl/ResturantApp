import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/models/food.dart';
import 'package:foodapp/services/firebase_storage.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../widgets/txt_field.dart';

class AddItem extends StatefulWidget {
  const AddItem({super.key});

  @override
  State<AddItem> createState() => _AddItemState();
}

class _AddItemState extends State<AddItem> {
  // ------------------ Variables ------------------
  String? selectedCategory;
  File? mainImageFile;
  List<Map<String, dynamic>> choices = [];

  final nameCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final timeCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  final choiceNameCtrl = TextEditingController();
  final choicePriceCtrl = TextEditingController();

  File? choiceImageFile;

  // Example category list
  List<String> categories = [
    'Lunch',
    'Breakfast',
    'Dinner',
    'Snack',
  ];

  // ------------------ Helpers ------------------
  Future<File?> getFile(String title, int type) async {
    FilePickerResult? result = await FilePicker.platform
        .pickFiles(dialogTitle: title, type: FileType.values[type]);
    if (result != null) {
      return File(result.files.single.path!);
    }
    return null;
  }

  Future<void> pickMainImage() async {
    final file = await getFile("Select Food Image", 1);
    if (file != null) {
      setState(() => mainImageFile = file);
    }
  }

  Future<void> pickChoiceImage() async {
    final file = await getFile("Select Choice Image", 1);
    if (file != null) {
      setState(() => choiceImageFile = file);
    }
  }

  void addChoice() {
    if (choiceNameCtrl.text.isEmpty || choicePriceCtrl.text.isEmpty) {
      Get.snackbar("Error", "Please enter choice name and price");
      return;
    }

    choices.add({
      'name': choiceNameCtrl.text.trim(),
      'price': double.tryParse(choicePriceCtrl.text) ?? 0,
      'file': choiceImageFile, // temporarily store file for later upload
      'imageUrl': null,
    });

    choiceNameCtrl.clear();
    choicePriceCtrl.clear();
    choiceImageFile = null;

    setState(() {});
  }

  Future<void> saveItem() async {
    if (nameCtrl.text.isEmpty ||
        selectedCategory == null ||
        mainImageFile == null ||
        priceCtrl.text.isEmpty) {
      Get.snackbar("Error", "Please fill all required fields");
      return;
    }

    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      // ---------------- Upload main image ----------------
      String imageUrl = await Get.find<FireStorageServices>()
          .uploadPic('food', mainImageFile!);

      // ---------------- Upload choice images ----------------
      List<Map<String, dynamic>> uploadedChoices = [];
      for (var c in choices) {
        String? imageUrl;
        if (c['file'] != null) {
          imageUrl = await Get.find<FireStorageServices>()
              .uploadPic('food/choices', c['file']);
        }
        uploadedChoices.add({
          'name': c['name'],
          'price': c['price'],
          'imageUrl': imageUrl,
        });
      }

      // ---------------- Save to Firestore ----------------
      final id = FirebaseFirestore.instance.collection('items').doc().id;

      final item = FoodItemModel(
        id: id,
        name: nameCtrl.text.trim(),
        category: selectedCategory!,
        imageUrl: imageUrl,
        price: double.tryParse(priceCtrl.text) ?? 0,
        time: timeCtrl.text.trim(),
        description: descCtrl.text.trim(),
        restaurantId: currentUser.id,
        restaurantName: currentUser.name,
        restaurantPicture: currentUser.profileImg,
        choices: uploadedChoices,
      );

      await FirebaseFirestore.instance
          .collection('items')
          .doc(id)
          .set(item.toMap());

      Get.back(); // close loading
      Get.back(); // go back to list
      Get.snackbar("Success", "Item added successfully");
    } catch (e) {
      Get.back();
      Get.snackbar("Error", e.toString());
    }
  }

  // ------------------ Build ------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          "Add New Item",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 4.h),
              text_widget("Add New Items",
                  fontSize: 16.sp, fontWeight: FontWeight.w600),
              SizedBox(height: 2.h),

              // ---------------- Main Image ----------------
              GestureDetector(
                onTap: pickMainImage,
                child: mainImageFile == null
                    ? Image.asset("assets/icons/upl.png",
                        width: Get.width, fit: BoxFit.cover)
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.file(mainImageFile!,
                            width: Get.width, height: 25.h, fit: BoxFit.cover),
                      ),
              ),
              SizedBox(height: 2.h),

              // ---------------- Fields ----------------
              textFieldWithPrefixSuffuxIconAndHintText(
                'Name',
                controller: nameCtrl,
                fillColor: Colors.white,
                mainTxtColor: Colors.black,
                radius: 12,
                padd: 16,
                bColor: const Color(0xffE6E6E6),
                hintColor: const Color(0xff868686),
                pColor: MyColors.primary1,
              ),
              SizedBox(height: 2.h),

              customDropDown(categories, "Category", selectedCategory,
                  (val) => setState(() => selectedCategory = val)),
              SizedBox(height: 2.h),

              textFieldWithPrefixSuffuxIconAndHintText(
                'Price per item',
                controller: priceCtrl,
                fillColor: Colors.white,
                mainTxtColor: Colors.black,
                radius: 12,
                padd: 16,
                bColor: const Color(0xffE6E6E6),
                hintColor: const Color(0xff868686),
                pColor: MyColors.primary1,
              ),
              SizedBox(height: 2.h),

              textFieldWithPrefixSuffuxIconAndHintText(
                'Time',
                controller: timeCtrl,
                fillColor: Colors.white,
                mainTxtColor: Colors.black,
                radius: 12,
                padd: 16,
                bColor: const Color(0xffE6E6E6),
                hintColor: const Color(0xff868686),
                pColor: MyColors.primary1,
              ),
              SizedBox(height: 2.h),

              textFieldWithPrefixSuffuxIconAndHintText(
                'Description',
                controller: descCtrl,
                line: 6,
                fillColor: Colors.white,
                mainTxtColor: Colors.black,
                radius: 12,
                padd: 16,
                bColor: const Color(0xffE6E6E6),
                hintColor: const Color(0xff868686),
                pColor: MyColors.primary1,
              ),
              SizedBox(height: 4.h),

              // ---------------- Choice Section ----------------
              Row(
                children: [
                  text_widget("Included Items", fontWeight: FontWeight.w600),
                  const Spacer(),
                  GestureDetector(
                    onTap: addChoice,
                    child: Container(
                      width: 22.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: MyColors.primary1,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: text_widget("Add",
                            color: Colors.white,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 3.h),

              // Choice Image Picker
              Row(
                children: [
                  GestureDetector(
                    onTap: pickChoiceImage,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: choiceImageFile == null
                          ? Image.asset("assets/icons/f1.png",
                              height: 5.6.h, width: 5.6.h, fit: BoxFit.cover)
                          : Image.file(choiceImageFile!,
                              height: 5.6.h, width: 5.6.h, fit: BoxFit.cover),
                    ),
                  ),
                  SizedBox(width: 3.w),
                  text_widget(
                    choiceImageFile == null
                        ? "Tap image to add (optional)"
                        : "Image selected",
                    fontSize: 14.sp,
                    color: const Color(0xff868686),
                  ),
                ],
              ),
              SizedBox(height: 2.h),

              textFieldWithPrefixSuffuxIconAndHintText(
                'Name',
                controller: choiceNameCtrl,
                fillColor: Colors.white,
                mainTxtColor: Colors.black,
                radius: 12,
                padd: 16,
                bColor: const Color(0xffE6E6E6),
                hintColor: const Color(0xff868686),
                pColor: MyColors.primary1,
              ),
              SizedBox(height: 2.h),

              textFieldWithPrefixSuffuxIconAndHintText(
                'Price per item',
                controller: choicePriceCtrl,
                fillColor: Colors.white,
                mainTxtColor: Colors.black,
                radius: 12,
                padd: 16,
                bColor: const Color(0xffE6E6E6),
                hintColor: const Color(0xff868686),
                pColor: MyColors.primary1,
              ),
              SizedBox(height: 3.h),

              // ---------------- Choice List ----------------
              Column(
                children: choices.map((c) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: c['file'] != null
                              ? Image.file(c['file'],
                                  height: 5.6.h,
                                  width: 5.6.h,
                                  fit: BoxFit.cover)
                              : Image.asset("assets/icons/f1.png",
                                  height: 5.6.h),
                        ),
                        SizedBox(width: 3.w),
                        text_widget(c['name'], fontSize: 15.sp),
                        const Spacer(),
                        text_widget("+\$${c['price']}", fontSize: 15.sp),
                        SizedBox(width: 2.w),
                        GestureDetector(
                          onTap: () {
                            setState(() => choices.remove(c));
                          },
                          child: Image.asset("assets/icons/del.png",
                              height: 2.6.h),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 6.h),

              gradientButton(
                "Save",
                font: 15,
                txtColor: MyColors.white,
                ontap: saveItem,
                width: 90,
                height: 5.6,
                radius: BorderRadius.circular(16.0),
                isColor: true,
                isGrediant: false,
                clr: MyColors.primary,
              ),
              SizedBox(height: 12.h),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- Custom Dropdown ----------------
Widget customDropDown(
  List<String> items,
  String title,
  String? selectedValue,
  ValueChanged<String?> onChanged,
) {
  return Container(
    height: 6.h,
    width: 100.w,
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0xffE6E6E6)),
      borderRadius: BorderRadius.circular(12),
    ),
    child: DropdownButtonHideUnderline(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: DropdownButton<String>(
          isExpanded: true,
          value: selectedValue,
          hint: Text(
            selectedValue ?? title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13.7.sp,
              fontWeight: FontWeight.w400,
              color: selectedValue != null ? Colors.black : Colors.black54,
            ),
          ),
          items: items
              .map(
                (String item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(item, style: GoogleFonts.nunito(fontSize: 14.sp)),
                ),
              )
              .toList(),
          onChanged: onChanged,
          icon: Icon(Remix.arrow_down_s_line, size: 2.5.h),
        ),
      ),
    ),
  );
}
