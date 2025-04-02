import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'colors.dart';
class AppTheme {

  static ThemeData themeData(BuildContext context) {

    return ThemeData(
      useMaterial3: false,
      primaryColor: colorPrimary,
      focusColor: colorPrimary,
      dividerColor: Colors.transparent,
      cardTheme: CardTheme(surfaceTintColor: Colors.white),
      fontFamily: 'ElMessiri', // Set the default font family here


      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: colorPrimary,
        selectionHandleColor: colorPrimary,
      ),

      appBarTheme: const AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        backgroundColor: colorPrimary,
        centerTitle: true,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black, fill: 0.1),
        titleTextStyle: TextStyle(fontSize: 22, color: Colors.black, fontFamily: 'Alexandria' ),
      ),
      iconTheme: const IconThemeData(color: Colors.white),
      colorScheme: ThemeData().colorScheme.copyWith(

        primary: colorPrimary,
        secondary: colorAccent,
        brightness: Brightness.light,
      ),

      buttonTheme: Theme.of(context).buttonTheme.copyWith(colorScheme: const ColorScheme.light()),
    );
  }
}
