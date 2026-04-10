import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nuraetask/Theme/Colors.dart';
import 'package:nuraetask/Theme/Fonts.dart';

class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    return ThemeData(
      brightness: Brightness.light,
      primarySwatch: primaryMaterialColor,
      primaryColor: kPrimaryColor,
      scaffoldBackgroundColor: whiteColor,
      canvasColor: whiteColor,
      textTheme: GoogleFonts.outfitTextTheme(Theme.of(context).textTheme),
      iconTheme: const IconThemeData(color: blackColor),
      elevatedButtonTheme: _elevatedButtonTheme(),
    );
  }

  static AppBar iconAppBar({
    Widget? title,
    bool centerTitle = false,
    List<Widget>? actions,
    bool implyLeading = true,
  }) {
    return AppBar(
      title: title,
      centerTitle: centerTitle,
      backgroundColor: backgroundColor,
      surfaceTintColor: backgroundColor,
      leading: implyLeading ? _backIcon() : null,
      actions: actions,
      titleTextStyle: AppTextStyles.subHeading.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
  }

  static Widget _backIcon() {
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: () => Get.back(),
      child: const Icon(Icons.arrow_back_ios_new_rounded, color: blackColor),
    );
  }

  static ElevatedButtonThemeData _elevatedButtonTheme({
    Color backgroundColor = kPrimaryColor,
  }) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        backgroundColor: backgroundColor,
        foregroundColor: whiteColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: AppTextStyles.subHeading,
      ),
    );
  }
}
