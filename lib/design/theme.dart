import 'package:flutter/material.dart';
import 'colors.dart';

final appTheme = ThemeData(
  primarySwatch: AppColors.primary,
  scaffoldBackgroundColor: AppColors.background,
  inputDecorationTheme: InputDecorationTheme(border: OutlineInputBorder()),
  buttonTheme: ButtonThemeData(
    buttonColor: AppColors.primary,
    textTheme: ButtonTextTheme.primary,
  ),
);
