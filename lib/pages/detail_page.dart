import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/lost_item.dart';
import '../services/item_service.dart';
import '../widgets/app_bar.dart';

class DetailPage extends StatefulWidget {
  final LostItem item;
  final ItemService? service; // bisa diganti service palsu saat testing

  const DetailPage({super.key, required this.item, this.service});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late final service = widget.service ?? ItemService();
  bool isSaving = false;

  // ubah status Hilang <-> Ditemukan lalu simpan ke file lokal
  Future<void> _toggleStatus() async {
    final t = AppLocalizations.of(context)!;
    setState(() => isSaving = true);

    widget.item.isFound = !widget.item.isFound;
    await service.updateLocal(widget.item);

    if (!mounted) return;
    setState(() => isSaving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(t.statusChanged)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final item = widget.item;

    return Scaffold(
      appBar: buildAppBar(t.itemDetail),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(title: Text(t.itemName), subtitle: Text(item.itemName)),
          ListTile(title: Text(t.description), subtitle: Text(item.description)),
          ListTile(title: Text(t.latitude), subtitle: Text('${item.latitude}')),
          ListTile(title: Text(t.longitude), subtitle: Text('${item.longitude}')),
          ListTile(
            title: Text(t.itemStatus),
            subtitle: Text(item.isFound ? t.found : t.lost),
          ),
          const SizedBox(height: 16),
          isSaving
              ? const Center(child: CircularProgressIndicator())
              : ElevatedButton(
                  onPressed: _toggleStatus,
                  child: Text(item.isFound ? t.markLost : t.markFound),
                ),
        ],
      ),
    );
  }
}
