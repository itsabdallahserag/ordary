import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/utils/validators.dart';
import '../../../../shared/widgets/app_primary_button.dart';
import '../../../../shared/widgets/app_text_field.dart';

/// Login screen based on the auth Figma design (left frame).
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _rememberMe = false;

  void _onLoginPressed() {
    if (_formKey.currentState?.validate() ?? false) {
      // TODO: Connect to the login API once backend integration starts.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Form(
            key: _formKey,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: IntrinsicHeight(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(height: 28.h),
                          _buildHeader(),
                          SizedBox(height: 44.h),
                          Text(
                            'login_title'.tr(),
                            textAlign: TextAlign.start,
                            style: AppTextStyles.bold26(
                              color: AppColors.textNavy,
                            ).copyWith(fontSize: 30.sp, height: 1.2),
                          ),
                          SizedBox(height: 24.h),
                          Text(
                            'phone_number'.tr(),
                            textAlign: TextAlign.start,
                            style: AppTextStyles.bold14(
                              color: AppColors.textNavy,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          AppTextField(
                            hintText: 'phone_hint'.tr(),
                            keyboardType: TextInputType.phone,
                            validator: Validators.phone,
                            verticalPadding: 16,
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8.w),
                              child: Container(
                                width: 40.w,
                                height: 40.w,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: AppColors.primarySoft,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: Icon(
                                  Icons.smartphone,
                                  color: AppColors.primary,
                                  size: 20.sp,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 22.h),
                          Text(
                            'password'.tr(),
                            textAlign: TextAlign.start,
                            style: AppTextStyles.bold14(
                              color: AppColors.textNavy,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          AppTextField(
                            obscureText: _obscurePassword,
                            onToggleVisibility: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                            ),
                            validator: Validators.password,
                            verticalPadding: 16,
                          ),
                          SizedBox(height: 28.h),
                          _buildRememberForgotRow(),
                          SizedBox(height: 36.h),
                          AppPrimaryButton(
                            label: 'login_title'.tr(),
                            onPressed: _onLoginPressed,
                          ),
                          SizedBox(height: 24.h),
                          _buildDivider(),
                          SizedBox(height: 24.h),
                          _buildGoogleButton(),
                          const Spacer(),
                          _buildRegisterPrompt(),
                          SizedBox(height: 64.h),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Directionality(
      // Keep brand on the left and add button on the right in RTL locales.
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'KOTTY',
            style: AppTextStyles.bold24(color: AppColors.textNavy),
          ),
          Container(
            width: 40.w,
            height: 40.w,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primarySoft,
            ),
            child: Icon(Icons.add, color: AppColors.primary, size: 20.sp),
          ),
        ],
      ),
    );
  }

  Widget _buildRememberForgotRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              value: _rememberMe,
              onChanged: (value) =>
                  setState(() => _rememberMe = value ?? false),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.r),
              ),
              side: BorderSide(color: AppColors.primary, width: 1.5.w),
              fillColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? AppColors.primary
                    : AppColors.white,
              ),
              checkColor: AppColors.white,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
            SizedBox(width: 6.w),
            Text(
              'remember_me'.tr(),
              style: AppTextStyles.regular14(color: AppColors.textMuted),
            ),
          ],
        ),
        GestureDetector(
          onTap: () {
            // TODO: Navigate to the forgot password screen once implemented.
          },
          child: Text(
            'forgot_password'.tr(),
            style: AppTextStyles.regular14(color: AppColors.primary),
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.borderLight)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text(
            'or'.tr(),
            style: AppTextStyles.regular14(color: AppColors.textMuted),
          ),
        ),
        const Expanded(child: Divider(color: AppColors.borderLight)),
      ],
    );
  }

  Widget _buildGoogleButton() {
    return Material(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: () {
          // TODO: Google sign-in is UI only until approved.
        },
        child: Container(
          height: 56.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // TODO: Replace with the official Google logo asset.
                Text(
                  'G',
                  style: AppTextStyles.bold24(
                    color: const Color(0xFF4285F4),
                  ),
                ),
                SizedBox(width: 10.w),
                Text(
                  'sign_in_with_google'.tr(),
                  style: AppTextStyles.bold16(color: AppColors.textNavy),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRegisterPrompt() {
    return Column(
      children: [
        Text(
          'no_account'.tr(),
          style: AppTextStyles.regular14(color: AppColors.textSecondary),
        ),
        SizedBox(height: 6.h),
        InkWell(
          onTap: () => context.pushNamed(Routes.register),
          borderRadius: BorderRadius.circular(8.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
            child: Text(
              'create_account'.tr(),
              style: AppTextStyles.bold16(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}
