import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FarmLogScreen extends StatelessWidget {
  const FarmLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    List<String> logs = [
      loc.log1,
      loc.log2,
      loc.log3,
    ];

    return Scaffold(
      appBar: AppBar(title: Text(loc.farmLog)),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: logs.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              title: Text(logs[index]),
            ),
          );
        },
      ),
    );
  }
}
