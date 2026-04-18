import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SecureSharedPref extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDark;

  const SecureSharedPref({
    super.key,
    required this.toggleTheme,
    required this.isDark,
  });

  @override
  State<SecureSharedPref> createState() => _SecureSharedPrefState();
}

class _SecureSharedPrefState extends State<SecureSharedPref> {
  final storage = const FlutterSecureStorage();

  var username = "";
  var usernameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  // ——— LOAD ———
  void loadData() async {
    String? value = await storage.read(key: "usernameKey"); // 👈 read()
    setState(() {
      username = value ?? "";
    });
  }

  // ——— SAVE ———
  void onSaveData() async {
    await storage.write(
      // 👈 write()
      key: "usernameKey",
      value: usernameController.text,
    );
    setState(() {
      username = usernameController.text;
    });
    usernameController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shared Preferences Example'),
        centerTitle: true,
        actions: [
          // 🌙 Theme Toggle Switch in AppBar
          Switch(
            value: widget.isDark,
            onChanged: (val) {
              widget.toggleTheme();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: usernameController,
              decoration: const InputDecoration(
                labelText: 'Enter text',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: onSaveData,
              style: ElevatedButton.styleFrom(minimumSize: const Size(200, 50)),
              child: const Text('Save & Clear'),
            ),

            const SizedBox(height: 40),

            const Text(
              'Current Saved Value:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Text(
              username.isEmpty ? 'No data saved' : username,
              style: const TextStyle(fontSize: 24, color: Colors.redAccent),
            ),
          ],
        ),
      ),
    );
  }
}
