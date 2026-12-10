import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uprak_pert10/l10n/app_localizations.dart';
import 'package:uprak_pert10/main.dart';
import 'package:uprak_pert10/models/lost_item.dart';
import 'package:uprak_pert10/pages/detail_page.dart';
import 'package:uprak_pert10/services/item_service.dart';

// service palsu supaya test tidak menulis ke file sungguhan
class FakeItemService extends ItemService {
  @override
  Future<void> updateLocal(LostItem item) async {}
}

void main() {
  testWidgets('judul AppBar memuat #229', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.textContaining('#229'), findsOneWidget);
  });

  testWidgets('tombol di Detail mengubah status barang', (tester) async {
    final item = LostItem(id: 1, itemName: 'Dompet', description: 'Hitam');

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('id'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: DetailPage(item: item, service: FakeItemService()),
      ),
    );
    await tester.pumpAndSettle();

    // awalnya Hilang
    expect(find.text('Hilang'), findsOneWidget);

    await tester.tap(find.text('Tandai Ditemukan'));
    await tester.pumpAndSettle();

    // setelah ditekan jadi Ditemukan
    expect(item.isFound, true);
    expect(find.text('Ditemukan'), findsOneWidget);
    expect(find.text('Tandai Hilang'), findsOneWidget);
  });
}
