import 'package:flutter/material.dart';

class MyTheme {

  // 🌞 Light Theme
  static final ThemeData myLightTheme = ThemeData(
    brightness: Brightness.light,

    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 25,
        color: Colors.redAccent,
      ),
      bodyMedium: TextStyle(
        fontSize: 20,
        color: Colors.blue,
      ),
    ),

    inputDecorationTheme: const InputDecorationTheme(
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.blueAccent,
          width: 2,
        ),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        textStyle: const TextStyle(fontSize: 15),
      ),
    ),
  );

  // 🌙 Dark Theme
  static final ThemeData myDarkTheme = ThemeData(
    brightness: Brightness.dark,

    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 25,
        color: Colors.orangeAccent,
      ),
      bodyMedium: TextStyle(
        fontSize: 20,
        color: Colors.white,
      ),
    ),

    inputDecorationTheme: const InputDecorationTheme(
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: Colors.white70,
          width: 2,
        ),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        textStyle: const TextStyle(fontSize: 15),
      ),
    ),
  );
}