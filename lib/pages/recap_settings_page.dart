import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../main.dart';
import '../services/item_service.dart';
import '../widgets/app_bar.dart';
import '../widgets/app_drawer.dart';

class RecapSettingsPage extends StatefulWidget {
  const RecapSettingsPage({super.key});

  @override
  State<RecapSettingsPage> createState() => _RecapSettingsPageState();
}

class _RecapSettingsPageState extends State<RecapSettingsPage> {
  final service = ItemService();
  bool isLoading = true;
  int jumlahHilang = 0;
  int jumlahDitemukan = 0;

  @override
  void initState() {
    super.initState();
    _loadRekap();
  }

  Future<void> _loadRekap() async {
    try {
      final items = await service.loadItems();
      final rekap = service.hitungStatus(items);
      if (!mounted) return;
      setState(() {
        jumlahHilang = rekap['hilang']!;
        jumlahDitemukan = rekap['ditemukan']!;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.loadFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    const judul = TextStyle(fontWeight: FontWeight.bold);

    return Scaffold(
      appBar: buildAppBar(t.recapSettings),
      drawer: const AppDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Rekap jumlah barang
          Text(t.recap, style: judul),
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : Column(
                  children: [
                    ListTile(title: Text(t.lost), trailing: Text('$jumlahHilang')),
                    ListTile(
                      title: Text(t.found),
                      trailing: Text('$jumlahDitemukan'),
                    ),
                  ],
                ),
          const SizedBox(height: 16),

          // Pengaturan bahasa dan tema
          Text(t.settings, style: judul),
          ListTile(
            title: Text(t.language),
            trailing: DropdownButton<String>(
              value: localeNotifier.value.languageCode,
              items: const [
                DropdownMenuItem(value: 'id', child: Text('Indonesia')),
                DropdownMenuItem(value: 'en', child: Text('English')),
              ],
              onChanged: (value) {
                if (value != null) {
                  localeNotifier.value = Locale(value);
                }
              },
            ),
          ),
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeNotifier,
            builder: (context, mode, child) {
              return SwitchListTile(
                title: Text(t.darkMode),
                value: mode == ThemeMode.dark,
                onChanged: (value) {
                  themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
                },
              );
            },
          ),
          const SizedBox(height: 16),

          // Profil
          Text(t.profile, style: judul),
          const ListTile(
            title: Text('Masyhuri Yudhistira'),
            subtitle: Text('NIM 20240801229\nNIM Ganjil - Paket 3 Set B'),
            isThreeLine: true,
          ),
        ],
      ),
    );
  }
}
