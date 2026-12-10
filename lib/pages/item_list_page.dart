import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/lost_item.dart';
import '../services/item_service.dart';
import '../widgets/app_bar.dart';
import '../widgets/app_drawer.dart';
import 'detail_page.dart';

class ItemListPage extends StatefulWidget {
  const ItemListPage({super.key});

  @override
  State<ItemListPage> createState() => _ItemListPageState();
}

class _ItemListPageState extends State<ItemListPage> {
  final service = ItemService();
  List<LostItem> items = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final data = await service.loadItems();
      if (!mounted) return;
      setState(() {
        items = data;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => isLoading = false);
      _showSnackBar(AppLocalizations.of(context)!.loadFailed);
    }
  }

  // hapus di API dulu, kalau berhasil baru hapus dari file lokal
  Future<void> _deleteItem(LostItem item) async {
    try {
      await service.deleteItem(item.id);
      setState(() => items.remove(item));
      await service.saveLocal(items);
      if (!mounted) return;
      _showSnackBar(AppLocalizations.of(context)!.deleteSuccess);
    } catch (e) {
      if (!mounted) return;
      _showSnackBar(AppLocalizations.of(context)!.deleteFailed);
    }
  }

  void _showSnackBar(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: buildAppBar(t.itemList),
      drawer: const AppDrawer(),
      body: _buildBody(t),
    );
  }

  Widget _buildBody(AppLocalizations t) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (items.isEmpty) {
      return Center(child: Text(t.emptyList));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemBuilder: (context, index) {
        final item = items[index];

        return Card(
          child: InkWell(
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DetailPage(item: item)),
              );
              // refresh supaya status terbaru dari Detail ikut tampil
              if (mounted) setState(() {});
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      item.itemName,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(child: Text(item.isFound ? t.found : t.lost)),
                      IconButton(
                        tooltip: t.delete,
                        icon: const Icon(Icons.delete),
                        onPressed: () => _deleteItem(item),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
