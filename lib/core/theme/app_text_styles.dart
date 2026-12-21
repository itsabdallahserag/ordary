import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Text styles using `Cairo` (supports Arabic & Latin cleanly).
///
/// Font sizes and weights (`w400` Regular, `w700` Bold) match the Figma file.
/// (`Inter` was used in Figma, which lacks Arabic glyphs; `Cairo` was selected
/// for the Arabic-first app experience.)
abstract class AppTextStyles {
  AppTextStyles._();

  static const String fontFamily = 'Cairo';

  static TextStyle _base({
    required double fontSize,
    required FontWeight fontWeight,
    Color color = AppColors.mainText,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.cairo(
      fontSize: fontSize.sp,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  // Bold styles (w700) — most frequent sizes in Figma
  static TextStyle bold26({Color color = AppColors.mainText}) =>
      _base(fontSize: 26, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold24({Color color = AppColors.mainText}) =>
      _base(fontSize: 24, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold22({Color color = AppColors.mainText}) =>
      _base(fontSize: 22, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold20({Color color = AppColors.mainText}) =>
      _base(fontSize: 20, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold18({Color color = AppColors.mainText}) =>
      _base(fontSize: 18, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold17({Color color = AppColors.mainText}) =>
      _base(fontSize: 17, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold16({Color color = AppColors.mainText}) =>
      _base(fontSize: 16, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold15({Color color = AppColors.mainText}) =>
      _base(fontSize: 15, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold14({Color color = AppColors.mainText}) =>
      _base(fontSize: 14, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold13({Color color = AppColors.mainText}) =>
      _base(fontSize: 13, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold12({Color color = AppColors.mainText}) =>
      _base(fontSize: 12, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold11({Color color = AppColors.mainText}) =>
      _base(fontSize: 11, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold10({Color color = AppColors.mainText}) =>
      _base(fontSize: 10, fontWeight: FontWeight.w700, color: color);

  static TextStyle bold9({Color color = AppColors.mainText}) =>
      _base(fontSize: 9, fontWeight: FontWeight.w700, color: color);

  // Regular styles (w400) — most frequent sizes in Figma
  static TextStyle regular18({Color color = AppColors.mainText}) =>
      _base(fontSize: 18, fontWeight: FontWeight.w400, color: color);

  static TextStyle regular16({Color color = AppColors.mainText}) =>
      _base(fontSize: 16, fontWeight: FontWeight.w400, color: color);

  static TextStyle regular14({Color color = AppColors.mainText}) =>
      _base(fontSize: 14, fontWeight: FontWeight.w400, color: color);

  static TextStyle regular13({Color color = AppColors.mainText}) =>
      _base(fontSize: 13, fontWeight: FontWeight.w400, color: color);

  static TextStyle regular12({Color color = AppColors.mainText}) =>
      _base(fontSize: 12, fontWeight: FontWeight.w400, color: color);

  static TextStyle regular11({Color color = AppColors.textSecondary}) =>
      _base(fontSize: 11, fontWeight: FontWeight.w400, color: color);

  static TextStyle regular10({Color color = AppColors.textSecondary}) =>
      _base(fontSize: 10, fontWeight: FontWeight.w400, color: color);

  static TextStyle regular9({Color color = AppColors.textSecondary}) =>
      _base(fontSize: 9, fontWeight: FontWeight.w400, color: color);

  static TextStyle regular8({Color color = AppColors.textSecondary}) =>
      _base(fontSize: 8, fontWeight: FontWeight.w400, color: color);
}
