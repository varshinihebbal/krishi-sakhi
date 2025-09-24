import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SettingsScreen extends StatelessWidget {
  final Function(Locale) setLocale;
  const SettingsScreen({super.key, required this.setLocale});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(loc.settings)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              loc.selectLanguage,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setLocale(const Locale('en'));
              },
              child: const Text("English"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                setLocale(const Locale('ml'));
              },
              child: const Text("മലയാളം"),
            ),
          ],
        ),
      ),
    );
  }
}
