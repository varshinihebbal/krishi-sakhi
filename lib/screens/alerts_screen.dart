import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    List<String> alerts = [
      loc.alert1,
      loc.alert2,
      loc.alert3,
    ];

    return Scaffold(
      appBar: AppBar(title: Text(loc.alerts)),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: alerts.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              title: Text(alerts[index]),
            ),
          );
        },
      ),
    );
  }
}
