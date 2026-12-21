import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ordary/core/logic/app_cubit/app_cubit.dart';

void main() {
  test('AppCubit defaults to Arabic locale and light theme mode', () {
    final cubit = AppCubit();
    addTearDown(cubit.close);

    expect(cubit.state.locale, const Locale('ar'));
    expect(cubit.state.themeMode, ThemeMode.light);
  });
}
