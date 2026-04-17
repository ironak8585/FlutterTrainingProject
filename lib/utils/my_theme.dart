import 'package:flutter/material.dart';

class MyTheme {
  static ThemeData myLightTheme = ThemeData(
      textTheme: TextTheme(
          headlineLarge: TextStyle(
              fontSize: 25,
              color: Colors.redAccent
          ),
          bodyMedium: TextStyle(
              fontSize: 20,
              color: Colors.blue
          )
      ),
      inputDecorationTheme: InputDecorationTheme(
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: Colors.blueAccent,
                width: 2
            )
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white70,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              textStyle: TextStyle(
                  fontSize: 15
              )
          )
      )

  );
}