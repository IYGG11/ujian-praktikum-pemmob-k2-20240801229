import 'package:flutter/material.dart';

import '../main.dart';

// AppBar yang sama untuk semua halaman, judul diawali #229
AppBar buildAppBar(String title) {
  return AppBar(
    title: Text('#229 | $title'),
    actions: [
      ValueListenableBuilder<ThemeMode>(
        valueListenable: themeNotifier,
        builder: (context, mode, child) {
          final isDark = mode == ThemeMode.dark;
          return IconButton(
            tooltip: isDark ? 'Light' : 'Dark',
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
            },
          );
        },
      ),
    ],
  );
}
