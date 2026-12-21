import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/di/dependency_injection.dart';
import 'core/logic/app_cubit/app_cubit.dart';
import 'core/logic/app_cubit/app_state.dart';
import 'core/routing/route_helper.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await setupGetIt();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('ar'), Locale('en')],
      path: 'assets/translations',
      startLocale: const Locale('ar'),
      fallbackLocale: const Locale('ar'),
      child: const OrdaryApp(),
    ),
  );
}

class OrdaryApp extends StatelessWidget {
  const OrdaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AppCubit>.value(
      value: getIt<AppCubit>(),
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return BlocBuilder<AppCubit, AppState>(
            builder: (context, state) {
              return MaterialApp.router(
                title: 'Ordary',
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                themeMode: state.themeMode,
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                routerConfig: RouteHelper.router,
              );
            },
          );
        },
      ),
    );
  }
}
