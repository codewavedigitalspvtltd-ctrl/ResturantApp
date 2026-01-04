import 'dart:io';

import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/page/auth/registration.dart/add_item.dart';
import 'package:foodapp/services/firebase_storage.dart';
import 'package:foodapp/services/firestore.dart';
import 'package:foodapp/services/global.dart';
import 'package:foodapp/widgets/custom_button.dart';
import 'package:foodapp/widgets/language.dart';
import 'package:foodapp/widgets/ontap.dart';
import 'package:foodapp/widgets/txt_field.dart';
import 'package:foodapp/widgets/txt_widget.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class EditProfileRes extends StatefulWidget {
  const EditProfileRes({super.key});

  @override
  State<EditProfileRes> createState() => _EditProfileResState();
}

class _EditProfileResState extends State<EditProfileRes> {
  Future<File?> getFile(
    String title,
    int type,
  ) async {
    FilePickerResult? result = await FilePicker.platform
        .pickFiles(dialogTitle: title, type: FileType.values[type]);
    if (result != null) {
      return File(result.files.single.path!);
    }
    return null;
  }

  String? localImage;
  File? file;
  String? localImage1;
  File? file1;
  @override
  void initState() {
    name.text = currentUser.name;
    number.text = currentUser.phone;
    email.text = currentUser.email;
    super.initState();
  }

  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController number = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
          "Edit Restaurant Profile",
          fontSize: 18.6.sp,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 1.5.h),
              Center(
                child: InkWell(
                  onTap: () {
                    getFile('Select Profile Image', 2).then((value) {
                      if (value != null) {
                        setState(() {
                          file = value;
                          localImage = value.path;
                        });
                      }
                    });
                  },
                  child: Stack(
                    children: [
                      localImage != null
                          ? CircleAvatar(
                              backgroundImage: Image.file(file!).image,
                              radius: 7.5.h,
                            )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child: FancyShimmerImage(
                                imageUrl: currentUser.profileImg,
                                height: 15.h,
                                width: 15.h,
                                boxFit: BoxFit.cover,
                              ),
                            ),
                      Positioned(
                          bottom: 2,
                          right: 2,
                          child: CircleAvatar(
                              radius: 1.5.h,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.camera_alt,
                                color: Colors.black,
                                size: 3.h,
                              )))
                    ],
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              textFieldWithPrefixSuffuxIconAndHintText(
                'Enter your Email'.tr,
                fillColor: Colors.white,
                mainTxtColor: Colors.black,
                radius: 12,
                controller: email,
                padd: 16,
                bColor: const Color(0xffE6E6E6),
                hintColor: const Color(0xff868686),
                pColor: MyColors.primary1,
              ),
              SizedBox(height: 2.h),
              textFieldWithPrefixSuffuxIconAndHintText(
                'Email Address'.tr,
                enable: false,
                controller: email,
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
                'Phone Number'.tr,
                controller: number,
                fillColor: Colors.white,
                mainTxtColor: Colors.black,
                radius: 12,
                padd: 16,
                bColor: const Color(0xffE6E6E6),
                hintColor: const Color(0xff868686),
                pColor: MyColors.primary1,
              ),
              SizedBox(height: 2.h),
              Center(
                child: InkWell(
                  onTap: () {
                    getFile('Select Profile Image', 2).then((value) {
                      if (value != null) {
                        setState(() {
                          file1 = value;
                          localImage1 = value.path;
                        });
                      }
                    });
                  },
                  child: localImage1 == null && currentUser.coverImg.isEmpty
                      ? Image.asset("assets/icons/cover.png")
                      : currentUser.coverImg.isNotEmpty && localImage1 == null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: FancyShimmerImage(
                                imageUrl: currentUser.coverImg,
                                height: 17.h,
                                width: 90.w,
                                boxFit: BoxFit.cover,
                              ),
                            )
                          : ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(
                                file1!,
                                height: 17.h,
                                width: 90.w,
                                fit: BoxFit.cover,
                              ),
                            ),
                ),
              ),
              SizedBox(height: 12.h),
              gradientButton(
                "Save",
                font: 15,
                txtColor: MyColors.white,
                ontap: () async {
                  if (name.text.isNotEmpty && number.text.isNotEmpty) {
                    if (file != null) {
                      currentUser.profileImg =
                          await Get.find<FireStorageServices>()
                              .uploadPic('post', file!);
                    }
                    if (file1 != null) {
                      currentUser.coverImg =
                          await Get.find<FireStorageServices>()
                              .uploadPic('post', file1!);
                    }
                    currentUser.name = name.text;
                    currentUser.phone = number.text;
                    await Get.find<FirestoreServices>().updateUser(currentUser);
                    EasyLoading.showSuccess('Saved Successfully');
                  } else {
                    EasyLoading.showInfo('Please submit all the fields');
                  }
                },
                width: 90,
                height: 5.6,
                radius: BorderRadius.circular(16.0),
                isColor: true,
                isGrediant: false,
                clr: MyColors.primary,
              ),
              SizedBox(height: 5.h),
            ],
          ),
        ),
      ),
    );
  }
}

class FeatureList1 extends StatelessWidget {
  final List<Map<String, String>> features = [
    {
      "icon": "",
      "text": "Lorem Ipsum is simply",
    },
    {
      "icon": "",
      "text": "Lorem Ipsum is simply",
    },
    {
      "icon": "",
      "text": "Lorem Ipsum is simply",
    },
  ];

  FeatureList1({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: features.map((feature) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Row(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 0.3.h,
                backgroundColor: Colors.white,
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Text(
                  feature['text']!,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
