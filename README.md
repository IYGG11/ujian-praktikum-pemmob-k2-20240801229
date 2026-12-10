# Campus Lost & Found

| | |
|---|---|
| Nama | Masyhuri Yudhistira |
| NIM | 20240801229 |
| Kategori NIM | Ganjil |
| Kelas | [isi kelas] |
| Paket | 3 Set B |

## Deskripsi

Campus Lost & Found adalah aplikasi Flutter untuk mencatat barang yang hilang dan barang yang ditemukan di lingkungan kampus. Data awal diambil dari API JSONPlaceholder (`/comments`), lalu disimpan ke file lokal `lost_items.json` supaya tetap bisa dibuka tanpa internet.

## Fitur

- Splash berisi nama dan NIM
- Daftar barang dalam GridView 2 kolom, beserta status Hilang/Ditemukan
- Hapus barang (DELETE ke API dan hapus dari file lokal)
- Buat laporan barang dengan validasi form
- Ambil lokasi pakai geolocator (kalau gagal pakai koordinat -6.1754, 106.8272)
- Detail barang dan tombol ubah status Hilang/Ditemukan
- Rekap jumlah barang Hilang dan Ditemukan
- Pengaturan bahasa Indonesia/English
- Tema Light/Dark warna oranye
- Data disimpan di file lokal (path_provider)
- Unit test dan widget test

## Screenshot

### Halaman

| Splash | Daftar Barang | Buat Laporan |
|---|---|---|
| ![Splash](screenshots/01_splash.png) | ![Daftar Barang](screenshots/02_daftar_barang.png) | ![Buat Laporan](screenshots/03_buat_laporan.png) |

| Detail | Rekap & Pengaturan |
|---|---|
| ![Detail](screenshots/04_detail.png) | ![Rekap & Pengaturan](screenshots/05_rekap_pengaturan.png) |

### Light / Dark

| Light | Dark |
|---|---|
| ![Light](screenshots/06_light.png) | ![Dark](screenshots/07_dark.png) |

### Bahasa

| Indonesia | English |
|---|---|
| ![Indonesia](screenshots/08_bahasa_id.png) | ![English](screenshots/09_bahasa_en.png) |

### Output flutter test

![flutter test](screenshots/10_flutter_test.png)
