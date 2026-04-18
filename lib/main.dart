import 'package:flutter/material.dart';
import 'package:storage_gsecl/shared_pref.dart';
import 'package:storage_gsecl/secure_shared_pref.dart';
import 'package:storage_gsecl/theme_service.dart';
import 'package:storage_gsecl/utils/my_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  bool isDark = await ThemeService.loadTheme();

  runApp(MyApp(isDark: isDark));
}

class MyApp extends StatefulWidget {
  final bool isDark;

  const MyApp({super.key, required this.isDark});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late bool isDark;

  @override
  void initState() {
    super.initState();
    isDark = widget.isDark;
  }

  void toggleTheme() async {
    setState(() {
      isDark = !isDark;
    });

    await ThemeService.saveTheme(isDark);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: MyTheme.myLightTheme,
      darkTheme: MyTheme.myDarkTheme,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

      // home: SharedPref(
      //   toggleTheme: toggleTheme,
      //   isDark: isDark,
      // ),
      home: SecureSharedPref(
        toggleTheme: toggleTheme,
        isDark: isDark,
      ),
    );
  }
}