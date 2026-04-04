import  'package:flutter/material.dart';
import 'package:hello_world/utils/theme/custom_theme/appbar_theme.dart';
import 'package:hello_world/utils/theme/custom_theme/bottom_sheet_theme.dart';
import 'package:hello_world/utils/theme/custom_theme/checkbox_theme.dart';
import 'package:hello_world/utils/theme/custom_theme/chip_theme.dart';
import 'package:hello_world/utils/theme/custom_theme/outlined_button_theme.dart';
import 'package:hello_world/utils/theme/custom_theme/text_field_theme.dart';
import 'package:hello_world/utils/theme/custom_theme/text_theme.dart';

import 'custom_theme/elevated_button_theme.dart';

class HAppTheme{
  HAppTheme._();

/// Light Theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    textTheme: HTextTheme.lightTextTheme,
    chipTheme: HChipTheme.lightChipTheme,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: HAppBarTheme.lightAppBarTheme,
    checkboxTheme: HCheckboxTheme.lightCheckboxTheme,
    bottomSheetTheme: HBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: HElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: HOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: HTextFormFieldTheme.lightInputDecorationTheme,
  );

 /// Dark Theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.dark,
    primaryColor: Colors.blue,
    textTheme: HTextTheme.darkTextTheme,
    chipTheme: HChipTheme.darkChipTheme,
    scaffoldBackgroundColor: Colors.black,
    appBarTheme: HAppBarTheme.darkAppBarTheme,
    checkboxTheme: HCheckboxTheme.darkCheckboxTheme,
    bottomSheetTheme: HBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: HElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: HOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: HTextFormFieldTheme.darkInputDecorationTheme,

  );
}
