import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/splash_logo_placeholder.dart';

/// Splash screen based on Figma frame `KOTTY_language 4` (node 4205:2).
/// Background color: `#F7F8FC` (vector node 4205:3).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )
      ..addStatusListener(_handleAnimationStatus)
      ..forward();

    // Moves physically left -> right regardless of RTL/LTR locale.
    _slideAnimation = Tween<double>(begin: -32, end: 32).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  void _handleAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted) {
      context.pushReplacementNamed(Routes.languageSelection);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: SafeArea(
        child: Center(
          child: Padding(
            // Slight upward offset to match Figma logo vertical placement (y=240 on 844h).
            padding: EdgeInsets.only(bottom: 84.h),
            child: AnimatedBuilder(
              animation: _slideAnimation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(_slideAnimation.value.w, 0),
                  child: child,
                );
              },
              child: const SplashLogoPlaceholder(),
            ),
          ),
        ),
      ),
    );
  }
}
