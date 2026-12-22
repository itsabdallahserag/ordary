import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_primary_button.dart';
import '../../../../shared/widgets/app_selectable_card.dart';

enum _LanguageOption { arabic, english }

/// Language selection screen based on Figma frame `KOTTY_language 4` (node 4205:2).
class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  // UI-first phase: selected language is kept in screen state only.
  _LanguageOption _selected = _LanguageOption.arabic;

  void _selectLanguage(_LanguageOption option) {
    if (_selected == option) return;
    setState(() => _selected = option);
  }

  void _toggleLanguage() {
    setState(() {
      _selected = _selected == _LanguageOption.arabic
          ? _LanguageOption.english
          : _LanguageOption.arabic;
    });
  }

  void _onContinue() {
    // TODO: Persist the selected language once backend integration starts.
    context.pushReplacementNamed(Routes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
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
                        SizedBox(height: 80.h),
                        Text(
                          'choose_language'.tr(),
                          textAlign: TextAlign.start,
                          style: AppTextStyles.bold26(color: AppColors.textNavy),
                        ),
                        Text(
                          'choose_language_subtitle'.tr(),
                          textAlign: TextAlign.start,
                          style: AppTextStyles.regular14(
                            color: AppColors.textMuted,
                          ),
                        ),
                        SizedBox(height: 32.h),
                        AppSelectableCard(
                          leading: const _FlagEmoji('🇬🇧'),
                          label: 'english'.tr(),
                          selected: _selected == _LanguageOption.english,
                          onTap: () => _selectLanguage(_LanguageOption.english),
                        ),
                        SizedBox(height: 12.h),
                        AppSelectableCard(
                          leading: const _FlagEmoji('🇪🇬'),
                          label: 'arabic'.tr(),
                          selected: _selected == _LanguageOption.arabic,
                          onTap: () => _selectLanguage(_LanguageOption.arabic),
                        ),
                        const Spacer(),
                        AppPrimaryButton(
                          label: 'continue'.tr(),
                          onPressed: _onContinue,
                        ),
                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Directionality(
      // Keep brand on the left and language toggle on the right in RTL locales.
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'KOTTY',
            style: AppTextStyles.bold24(color: AppColors.textNavy),
          ),
          Material(
            color: AppColors.secondaryLight,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: _toggleLanguage,
              child: SizedBox(
                width: 40.w,
                height: 40.w,
                child: Icon(
                  Icons.translate,
                  color: AppColors.primary,
                  size: 20.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Temporary flag placeholder until proper flag assets are added.
class _FlagEmoji extends StatelessWidget {
  const _FlagEmoji(this.flag);

  final String flag;

  @override
  Widget build(BuildContext context) {
    return Text(flag, style: TextStyle(fontSize: 20.sp));
  }
}
