import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../widget/feature_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(loc.dashboard)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
          children: [
            FeatureCard(
              icon: Icons.person,
              label: loc.profile,
              // Navigate on tap
              // wrap with GestureDetector if needed
            ),
            FeatureCard(
              icon: Icons.notifications,
              label: loc.alerts,
            ),
            FeatureCard(
              icon: Icons.agriculture,
              label: loc.farmLog,
            ),
            FeatureCard(
              icon: Icons.mic,
              label: loc.voice,
            ),
            FeatureCard(
              icon: Icons.settings,
              label: loc.settings,
            ),
          ],
        ),
      ),
    );
  }
}
