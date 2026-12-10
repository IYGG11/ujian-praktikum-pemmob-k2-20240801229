import 'package:flutter_test/flutter_test.dart';
import 'package:uprak_pert10/models/lost_item.dart';
import 'package:uprak_pert10/services/item_service.dart';

void main() {
  test('fromJson mengubah data /comments jadi LostItem', () {
    // contoh data dari jsonplaceholder /comments
    final json = {
      'postId': 1,
      'id': 1,
      'name': 'id labore ex et quam laborum',
      'body': 'laudantium enim quasi est quidem magnam voluptate',
    };

    final item = LostItem.fromJson(json);

    expect(item.id, 1);
    expect(item.itemName, 'id labore ex et quam laborum');
    expect(item.description, 'laudantium enim quasi est quidem magnam voluptate');
    expect(item.isFound, false);
    expect(item.latitude, 0.0);
    expect(item.longitude, 0.0);
  });

  test('hitungStatus menghitung jumlah Hilang dan Ditemukan', () {
    final items = [
      LostItem(id: 1, itemName: 'Dompet', description: 'Hitam', isFound: false),
      LostItem(id: 2, itemName: 'Kunci', description: 'Motor', isFound: true),
      LostItem(id: 3, itemName: 'Botol', description: 'Biru', isFound: false),
    ];

    final hasil = ItemService().hitungStatus(items);

    expect(hasil['hilang'], 2);
    expect(hasil['ditemukan'], 1);
  });
}
