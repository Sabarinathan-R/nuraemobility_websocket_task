import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nuraetask/Theme/Colors.dart';

class AppTextStyles {
  static TextStyle get title => GoogleFonts.outfit(
        fontSize: 20.sp,
        fontWeight: FontWeight.w700,
        color: blackColor,
      );

  static TextStyle get subHeading => GoogleFonts.outfit(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        color: blackColor,
      );

  static TextStyle get label => GoogleFonts.outfit(
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
        color: blackColor,
      );
      
  static TextStyle get body => GoogleFonts.outfit(
        fontSize: 13.sp,
        fontWeight: FontWeight.w400,
        color: blackColor,
      );
      
  static TextStyle get monospace => GoogleFonts.firaCode(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: blackColor,
      );
}

extension TextStyleExtensions on TextStyle {
  TextStyle get bold => copyWith(fontWeight: FontWeight.bold);
  TextStyle get italic => copyWith(fontStyle: FontStyle.italic);
  TextStyle withColor(Color color) => copyWith(color: color);
}
