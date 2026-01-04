import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dash/flutter_dash.dart';
import 'package:foodapp/config/colors.dart';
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

class AddDeal extends StatefulWidget {
  const AddDeal({super.key});

  @override
  State<AddDeal> createState() => _AddDealState();
}

class _AddDealState extends State<AddDeal> {
  // -------------------- CONTROLLERS --------------------
  final nameCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final timeCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  File? imageFile;

  // -------------------- FILE PICKER --------------------
  Future<File?> getFile(String title) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      dialogTitle: title,
      type: FileType.image,
    );
    if (result != null) {
      return File(result.files.single.path!);
    }
    return null;
  }

  Future<void> pickImage() async {
    final file = await getFile("Select Deal Image");
    if (file != null) {
      setState(() => imageFile = file);
    }
  }

  // -------------------- SAVE DEAL --------------------
  Future<void> saveDeal() async {
    if (nameCtrl.text.isEmpty ||
        priceCtrl.text.isEmpty ||
        timeCtrl.text.isEmpty ||
        descCtrl.text.isEmpty ||
        imageFile == null) {
      Get.snackbar("Error", "Please fill all fields and select an image");
      return;
    }

    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      // Upload image to Firebase Storage
      String imageUrl =
          await Get.find<FireStorageServices>().uploadPic('deals', imageFile!);

      final id = FirebaseFirestore.instance.collection('deals').doc().id;

      // Save Deal to Firestore
      await FirebaseFirestore.instance.collection('deals').doc(id).set({
        'id': id,
        'name': nameCtrl.text.trim(),
        'price': double.tryParse(priceCtrl.text.trim()) ?? 0.0,
        'time': timeCtrl.text.trim(),
        'description': descCtrl.text.trim(),
        'imageUrl': imageUrl,
        'restaurantName': currentUser.name,
        'restaurantPicture': currentUser.profileImg,
        'restaurantId': currentUser.id,
        'createdAt': FieldValue.serverTimestamp(),
      });

      Get.back(); // close loading
      Get.back(); // close page
      Get.snackbar("Success", "Deal added successfully");
    } catch (e) {
      Get.back();
      Get.snackbar("Error", e.toString());
    }
  }

  // -------------------- UI --------------------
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
          "Add New Deal",
          fontSize: 19.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 4.h),
                text_widget(
                  "Add Deal",
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: 2.h),

                // -------------- Image Picker --------------
                GestureDetector(
                  onTap: pickImage,
                  child: imageFile == null
                      ? Image.asset("assets/icons/upl.png",
                          width: Get.width, fit: BoxFit.cover)
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.file(
                            imageFile!,
                            width: Get.width,
                            height: 25.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                ),
                SizedBox(height: 2.h),

                // -------------- Deal Fields --------------
                textFieldWithPrefixSuffuxIconAndHintText(
                  'Deal Name',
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

                textFieldWithPrefixSuffuxIconAndHintText(
                  'Price',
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
                  'Time (e.g. 10-15 mins)',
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

                SizedBox(height: 6.h),

                // -------------- Save Button --------------
                gradientButton(
                  "Save",
                  font: 15,
                  txtColor: MyColors.white,
                  ontap: saveDeal,
                  width: 90,
                  height: 5.6,
                  radius: BorderRadius.circular(16.0),
                  isColor: true,
                  isGrediant: false,
                  clr: MyColors.primary,
                ),
                SizedBox(height: 14.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
