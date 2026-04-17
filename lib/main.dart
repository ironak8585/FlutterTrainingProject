import 'package:flutter/material.dart';
import 'package:storage_gsecl/emp_reg_form.dart';
import 'package:storage_gsecl/home.dart';
import 'package:storage_gsecl/reg_form.dart';
import 'package:storage_gsecl/utils/my_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: MyTheme.myLightTheme,
      home: EmpRegForm(),
    );
  }
}