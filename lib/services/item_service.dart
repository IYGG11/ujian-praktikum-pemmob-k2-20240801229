import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../models/lost_item.dart';

class ItemService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/comments';

  // ===== API =====

  Future<List<LostItem>> fetchItems() async {
    final response = await http.get(Uri.parse('$baseUrl?_limit=5'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => LostItem.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil data dari API');
    }
  }

  Future<LostItem> addItem(LostItem item) async {
    final body = item.toJson();
    body.remove('id'); // id dibuat oleh server

    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(body),
    );
    if (response.statusCode == 201) {
      return LostItem.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Gagal menambah data');
    }
  }

  Future<void> deleteItem(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    if (response.statusCode != 200) {
      throw Exception('Gagal menghapus data');
    }
  }

  // ===== File lokal =====

  Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/lost_items.json');
  }

  Future<List<LostItem>> readLocal() async {
    final file = await _getFile();
    if (!await file.exists()) return [];

    final isi = await file.readAsString();
    if (isi.isEmpty) return [];

    final List data = jsonDecode(isi);
    return data.map((e) => LostItem.fromJson(e)).toList();
  }

  Future<void> saveLocal(List<LostItem> items) async {
    final file = await _getFile();
    final data = items.map((e) => e.toJson()).toList();
    await file.writeAsString(jsonEncode(data));
  }

  Future<void> addLocal(LostItem item) async {
    final items = await readLocal();
    // API selalu balikin id 501, jadi id dibuat ulang biar tidak dobel
    item.id = DateTime.now().millisecondsSinceEpoch;
    items.add(item);
    await saveLocal(items);
  }

  Future<void> updateLocal(LostItem item) async {
    final items = await readLocal();
    final index = items.indexWhere((e) => e.id == item.id);
    if (index != -1) {
      items[index] = item;
      await saveLocal(items);
    }
  }

  // dipanggil saat app dibuka: baca lokal dulu, kalau kosong baru ambil dari API
  Future<List<LostItem>> loadItems() async {
    List<LostItem> items = await readLocal();
    if (items.isEmpty) {
      items = await fetchItems();
      await saveLocal(items);
    }
    return items;
  }

  // ===== Statistik =====

  Map<String, int> hitungStatus(List<LostItem> items) {
    final ditemukan = items.where((item) => item.isFound).length;
    return {
      'hilang': items.length - ditemukan,
      'ditemukan': ditemukan,
    };
  }
}
