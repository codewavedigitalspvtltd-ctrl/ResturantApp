
import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:foodapp/controllers/language_controller.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:remixicon/remixicon.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


class LanguageDropdown extends StatefulWidget {
  final Color bColors;

  const LanguageDropdown({super.key,required this.bColors});
  @override
  _LanguageDropdownState createState() => _LanguageDropdownState();
}
class _LanguageDropdownState extends State<LanguageDropdown> {
  final List<Map<String, String>> languages = [
    {
      "name": "English",
      "flag": "https://flagcdn.com/w320/gb.png",
    },
    {
      "name": "French",
      "flag": "https://upload.wikimedia.org/wikipedia/commons/6/62/Flag_of_France.png",
    },
  ];

  late Map<String, String> selectedLanguage;

  @override
  void initState() {
    super.initState();
    // Set the default selection based on appLanguage
    selectedLanguage = languages.firstWhere(
      (lang) => lang["name"] == (appLanguage == "en" ? "English" : "French"),
      orElse: () => languages[0], // Fallback to first language
    );
  }

  void _updateLanguage(LanguageController controller, String langCode) {
    controller.language = langCode;
    appLanguage = langCode;

    Get.updateLocale(Locale(langCode == "en" ? 'en' : 'fr', langCode == "en" ? 'US' : 'FR'));
    controller.update();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LanguageController>(
      init: LanguageController(),
      builder: (LanguageController con) => Theme(
  data: ThemeData(canvasColor: Colors.white),
  child: Container(
    height: 3.4.h,
    
    padding: EdgeInsets.symmetric(horizontal: 0.0, vertical: 0.0),
    decoration: BoxDecoration(
      color: widget.bColors,
      borderRadius: BorderRadius.circular(40),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.123),
          spreadRadius: 2,
          blurRadius: 4,
          offset: Offset(0, 0),
        ),
      ],
    ),
    child: DropdownButtonHideUnderline(
  child: DropdownButton<Map<String, String>>(
    dropdownColor: MyColors.primary1,
    borderRadius: BorderRadius.circular(16),
    // padding: EdgeInsets.all(1),
    
    elevation: 4,
    
    alignment: Alignment.centerLeft, // aligns dropdown under button
    value: selectedLanguage,
    icon: Padding(
      padding: EdgeInsets.all(4),
      child: Icon(
        Remix.arrow_down_s_line,
        color: Colors.white,
        size: 2.h,
      ),
    ),
    onChanged: (Map<String, String>? newValue) {
      if (newValue == null) return;

      setState(() {
        selectedLanguage = newValue;
        appLanguage = newValue["name"] == "English" ? "en" : "fr";
      });

      _updateLanguage(con, appLanguage);
    },
    items: languages.map<DropdownMenuItem<Map<String, String>>>((lang) {
      return DropdownMenuItem<Map<String, String>>(
        value: lang,
        child: Container(
          padding: EdgeInsets.only(right: 0), // 👈 margin inside dropdown
          child: Row(
            children: [
              SizedBox(width: 2.w),
              if (lang["flag"]!.isNotEmpty)
                CircleAvatar(
                  backgroundColor: Colors.transparent,
                  backgroundImage: NetworkImage(lang["flag"]!),
                  radius: 0.8.h,
                ),
              SizedBox(width: 2.w),
              Text(
                lang["name"]!,
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 2.w),
            ],
          ),
        ),
      );
    }).toList(),
  ),
)

  ),
)
    );
  }
}





class LanguageDropdown1 extends StatefulWidget {
  final Color bColors;

  const LanguageDropdown1({super.key,required this.bColors});
  @override
  _LanguageDropdown1State createState() => _LanguageDropdown1State();
}
class _LanguageDropdown1State extends State<LanguageDropdown1> {
  final List<Map<String, String>> languages = [
    {
      "name": "English",
      "flag": "https://flagcdn.com/w320/gb.png",
    },
    {
      "name": "French",
      "flag": "https://upload.wikimedia.org/wikipedia/commons/6/62/Flag_of_France.png",
    },
  ];

  late Map<String, String> selectedLanguage;

  @override
  void initState() {
    super.initState();
    // Set the default selection based on appLanguage
    selectedLanguage = languages.firstWhere(
      (lang) => lang["name"] == (appLanguage == "en" ? "English" : "French"),
      orElse: () => languages[0], // Fallback to first language
    );
  }

  void _updateLanguage(LanguageController controller, String langCode) {
    controller.language = langCode;
    appLanguage = langCode;

    Get.updateLocale(Locale(langCode == "en" ? 'en' : 'fr', langCode == "en" ? 'US' : 'FR'));
    controller.update();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LanguageController>(
      init: LanguageController(),
      builder: (LanguageController con) => Theme(
  data: ThemeData(canvasColor: Colors.white),
  child: Container(
    // height: 5.h,
    
    padding: EdgeInsets.symmetric(horizontal: 22.0, vertical: 6.0),
    decoration: BoxDecoration(
      color: Colors.white,
    border: Border.all(
      color: Color(0xffEFEFEF),
    ),
      borderRadius: BorderRadius.circular(16),
     ),
    child: DropdownButtonHideUnderline(
  child: DropdownButton<Map<String, String>>(
    dropdownColor: MyColors.white,
    borderRadius: BorderRadius.circular(16),
    // padding: EdgeInsets.all(1),
    
    elevation: 4,
    
    alignment: Alignment.centerLeft, // aligns dropdown under button
    value: selectedLanguage,
    icon: Padding(
      padding: EdgeInsets.all(4),
      child: Icon(
        Remix.arrow_down_s_line,
        color: Colors.black,
        size: 2.h,
      ),
    ),
    onChanged: (Map<String, String>? newValue) {
      if (newValue == null) return;

      setState(() {
        selectedLanguage = newValue;
        appLanguage = newValue["name"] == "English" ? "en" : "fr";
      });

      _updateLanguage(con, appLanguage);
    },
    items: languages.map<DropdownMenuItem<Map<String, String>>>((lang) {
      return DropdownMenuItem<Map<String, String>>(
        value: lang,
        child: Container(
          padding: EdgeInsets.only(right: 12), // 👈 margin inside dropdown
          child: Row(
            children: [
              // SizedBox(width: 2.w),
              if (lang["flag"]!.isNotEmpty)
                CircleAvatar(
                  backgroundColor: Colors.transparent,
                  backgroundImage: NetworkImage(lang["flag"]!),
                  radius: 1.4.h,
                ),
              SizedBox(width: 5.w),
              Text(
                lang["name"]!,
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.black,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 2.w),
            ],
          ),
        ),
      );
    }).toList(),
  ),
)

  ),
)
    );
  }
}
