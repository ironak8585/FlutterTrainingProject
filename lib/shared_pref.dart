import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPref extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDark;

  const SharedPref({
    super.key,
    required this.toggleTheme,
    required this.isDark,
  });

  @override
  State<SharedPref> createState() => _SharedPrefState();
}

class _SharedPrefState extends State<SharedPref> {
  var username = "";
  var usernameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String savedValue = sp.getString("usernameKey") ?? "";

    setState(() {
      username = savedValue;
      usernameController.text = savedValue;
    });
  }

  void onSaveData() async {
    SharedPreferences sp = await SharedPreferences.getInstance();

    String value = usernameController.text;

    await sp.setString("usernameKey", value);

    setState(() {
      username = value;
      usernameController.clear();
    });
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
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(200, 50),
              ),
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
              style: const TextStyle(
                fontSize: 24,
                color: Colors.redAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}