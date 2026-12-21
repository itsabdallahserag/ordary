import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app_state.dart';

/// Holds app-wide UI state (locale and theme mode).
/// Currently defaults to Arabic (`ar`) and Light Mode.
class AppCubit extends Cubit<AppState> {
  AppCubit() : super(const AppState());

  void changeLocale(Locale locale) {
    if (state.locale == locale) return;
    emit(state.copyWith(locale: locale));
  }

  void changeThemeMode(ThemeMode themeMode) {
    if (state.themeMode == themeMode) return;
    emit(state.copyWith(themeMode: themeMode));
  }
}
