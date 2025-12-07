import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final Box settingsBox;

  ThemeCubit(this.settingsBox)
    : super(
        settingsBox.get("theme") == "dark" ? ThemeMode.dark : ThemeMode.light,
      );

  void toggleTheme(bool isDark) {
    settingsBox.put("theme", isDark ? "dark" : "light");
    emit(isDark ? ThemeMode.dark : ThemeMode.light);
  }
}
