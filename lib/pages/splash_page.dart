import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../widgets/app_bar.dart';
import 'item_list_page.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: buildAppBar(t.appTitle),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(t.appTitle),
              const SizedBox(height: 20),
              const Text('Masyhuri Yudhistira'),
              const Text('NIM 20240801229'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: o(context) => const ItemListPage()),
                  );
                },
                child: Text(t.enter),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
