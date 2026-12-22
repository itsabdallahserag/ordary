import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Temporary UI placeholder matching the Figma `splash_logo` (node 4205:19).
///
/// TODO: Once the `splash_logo.png` asset is added under `assets/images/`
/// and declared in `pubspec.yaml`, replace this widget body with:
/// `Image.asset('assets/images/splash_logo.png', width: 260.w, fit: BoxFit.contain)`.
class SplashLogoPlaceholder extends StatelessWidget {
  const SplashLogoPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      // Keep brand wordmark "Ordary" LTR even when app locale is Arabic (RTL).
      textDirection: TextDirection.ltr,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 144.w,
            height: 132.h,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(32.r),
            ),
            alignment: Alignment.center,
            child: Icon(
              Icons.shopping_cart_rounded,
              color: AppColors.white,
              size: 76.sp,
            ),
          ),
          SizedBox(height: 8.h),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'O',
                  style: AppTextStyles.bold26(color: AppColors.primary).copyWith(
                    fontSize: 48.sp,
                    height: 1.0,
                    letterSpacing: -1,
                  ),
                ),
                TextSpan(
                  text: 'rdary',
                  style: AppTextStyles.bold26(color: AppColors.textNavy).copyWith(
                    fontSize: 48.sp,
                    height: 1.0,
                    letterSpacing: -1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
