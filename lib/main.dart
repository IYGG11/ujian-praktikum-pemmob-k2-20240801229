import 'package:flutter/material.dart';

import 'l10n/app_localizations.dart';
import 'pages/splash_page.dart';

// tema dan bahasa disimpan global supaya bisa diubah dari halaman mana saja
final themeNotifier = ValueNotifier<ThemeMode>(ThemeMode.light);
final localeNotifier = ValueNotifier<Locale>(const Locale('id'));

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // rebuild MaterialApp kalau tema atau bahasa berubah
    return ListenableBuilder(
      listenable: Listenable.merge([themeNotifier, localeNotifier]),
      builder: (context, child) {
        return MaterialApp(
          title: 'Campus Lost & Found',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepOrange,
              secondary: Colors.amber,
            ),
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepOrange,
              secondary: Colors.amber,
              brightness: Brightness.dark,
            ),
          ),
          themeMode: themeNotifier.value,
          locale: localeNotifier.value,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const SplashPage(),
        );
      },
    );
  }
}
