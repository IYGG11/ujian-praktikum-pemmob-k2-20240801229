import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../pages/item_list_page.dart';
import '../pages/recap_settings_page.dart';
import '../pages/report_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  // tutup drawer lalu ganti halaman
  void _bukaHalaman(BuildContext context, Widget page) {
    Navigator.pop(context);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(child: Text(t.appTitle)),
          ListTile(
            leading: const Icon(Icons.list),
            title: Text(t.itemList),
            onTap: () => _bukaHalaman(context, const ItemListPage()),
          ),
          ListTile(
            leading: const Icon(Icons.add_box),
            title: Text(t.reportItem),
            onTap: () => _bukaHalaman(context, const ReportPage()),
          ),
          ListTile(
            leading: const Icon(Icons.bar_chart),
            title: Text(t.recapSettings),
            onTap: () => _bukaHalaman(context, const RecapSettingsPage()),
          ),
        ],
      ),
    );
  }
}
