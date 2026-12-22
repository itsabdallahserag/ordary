import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/utils/validators.dart';
import '../../../../shared/widgets/app_primary_button.dart';
import '../../../../shared/widgets/app_secondary_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../data/egypt_governorates.dart';

/// Register screen based on the auth Figma design (right frame).
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  String? _selectedGovernorate;
  String? _selectedArea;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onGovernorateChanged(String? value) {
    setState(() {
      _selectedGovernorate = value;
      // Reset area whenever the governorate changes.
      _selectedArea = null;
    });
  }

  void _onRegisterPressed() {
    if (_formKey.currentState?.validate() ?? false) {
      // TODO: Connect to the register API once backend integration starts.
    }
  }

  void _goToLogin() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.pushReplacementNamed(Routes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.w),
          child: Form(
            key: _formKey,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 36.h),
                        _buildAvatar(),
                        SizedBox(height: 14.h),
                        Text(
                          'register_title'.tr(),
                          textAlign: TextAlign.start,
                          style: AppTextStyles.bold26(
                            color: AppColors.textNavy,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'register_subtitle'.tr(),
                          textAlign: TextAlign.start,
                          style: AppTextStyles.regular13(
                            color: AppColors.textMuted,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        _buildFieldLabel('full_name'.tr()),
                        SizedBox(height: 4.h),
                        AppTextField(
                          hintText: 'full_name_hint'.tr(),
                          validator: Validators.fullName,
                          prefixIcon: _prefixIcon(Icons.person_outline),
                        ),
                        SizedBox(height: 4.h),
                        _buildFieldLabel('phone_number'.tr()),
                        SizedBox(height: 4.h),
                        AppTextField(
                          hintText: 'phone_hint'.tr(),
                          keyboardType: TextInputType.phone,
                          validator: Validators.phone,
                          prefixIcon: _prefixIcon(Icons.phone_outlined),
                        ),
                        SizedBox(height: 4.h),
                        _buildFieldLabel('governorate'.tr()),
                        SizedBox(height: 4.h),
                        _buildDropdown(
                          key: const ValueKey('governorate'),
                          hintText: 'governorate_hint'.tr(),
                          icon: Icons.location_on_outlined,
                          initialValue: _selectedGovernorate,
                          items: EgyptGovernorates.names,
                          onChanged: _onGovernorateChanged,
                          validator: Validators.required,
                        ),
                        SizedBox(height: 4.h),
                        _buildFieldLabel('area'.tr()),
                        SizedBox(height: 4.h),
                        _buildDropdown(
                          key: ValueKey('area_${_selectedGovernorate ?? ''}'),
                          hintText: 'area_hint'.tr(),
                          icon: Icons.my_location_outlined,
                          initialValue: _selectedArea,
                          items: EgyptGovernorates.areasOf(_selectedGovernorate),
                          onChanged: _selectedGovernorate == null
                              ? null
                              : (value) => setState(() => _selectedArea = value),
                          validator: Validators.required,
                        ),
                        SizedBox(height: 4.h),
                        _buildFieldLabel('password'.tr()),
                        SizedBox(height: 4.h),
                        AppTextField(
                          controller: _passwordController,
                          hintText: 'password_hint'.tr(),
                          obscureText: _obscurePassword,
                          onToggleVisibility: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                          validator: Validators.password,
                        ),
                        SizedBox(height: 4.h),
                        _buildFieldLabel('confirm_password'.tr()),
                        SizedBox(height: 4.h),
                        AppTextField(
                          controller: _confirmPasswordController,
                          hintText: 'password_hint'.tr(),
                          obscureText: _obscureConfirmPassword,
                          onToggleVisibility: () => setState(
                            () => _obscureConfirmPassword =
                                !_obscureConfirmPassword,
                          ),
                          validator: (value) => Validators.confirmPassword(
                            value,
                            _passwordController.text,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        AppPrimaryButton(
                          label: 'register_button'.tr(),
                          onPressed: _onRegisterPressed,
                          height: 48,
                        ),
                        SizedBox(height: 14.h),
                        AppSecondaryButton(
                          label: 'previous'.tr(),
                          onPressed: _goToLogin,
                          height: 48,
                        ),
                        SizedBox(height: 20.h),
                        _buildLoginPrompt(),
                        SizedBox(height: 24.h),
                      ],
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

  Widget _buildAvatar() {
    return Center(
      child: Container(
        width: 68.w,
        height: 68.w,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.primary,
        ),
        child: Icon(
          Icons.person_outline,
          color: AppColors.white,
          size: 34.sp,
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String text) {
    return Text(
      text,
      textAlign: TextAlign.start,
      style: AppTextStyles.bold14(color: AppColors.textNavy),
    );
  }

  Widget _prefixIcon(IconData icon) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Icon(icon, color: AppColors.textMuted, size: 20.sp),
    );
  }

  Widget _buildDropdown({
    required Key key,
    required String hintText,
    required IconData icon,
    required String? initialValue,
    required List<String> items,
    required ValueChanged<String?>? onChanged,
    required FormFieldValidator<String> validator,
  }) {
    return DropdownButtonFormField<String>(
      key: key,
      initialValue: initialValue,
      isExpanded: true,
      isDense: true,
      icon: const SizedBox.shrink(),
      style: AppTextStyles.regular14(color: AppColors.textNavy),
      dropdownColor: AppColors.card,
      borderRadius: BorderRadius.circular(12.r),
      validator: validator,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        prefixIcon: _prefixIcon(icon),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
      ),
      items: items
          .map(
            (item) => DropdownMenuItem<String>(
              value: item,
              child: Text(item, overflow: TextOverflow.ellipsis),
            ),
          )
          .toList(),
    );
  }

  Widget _buildLoginPrompt() {
    return GestureDetector(
      onTap: _goToLogin,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '${'have_account'.tr()} ',
              style: AppTextStyles.regular14(
                color: AppColors.textSecondary,
              ),
            ),
            TextSpan(
              text: 'login_link'.tr(),
              style: AppTextStyles.bold14(color: AppColors.primary),
              recognizer: TapGestureRecognizer()..onTap = _goToLogin,
            ),
          ],
        ),
        textAlign: TextAlign.start,
      ),
    );
  }
}
