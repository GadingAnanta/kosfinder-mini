# KosFinder Mini

Aplikasi Flutter pertama dengan pendekatan vibe coding (iterasi kecil + review kode).
Menampilkan data kos secara lokal (dummy data, tanpa backend dan tanpa package tambahan).

## Fitur

- 6 data kos dummy (nama, lokasi, harga per bulan dengan format Rupiah).
- Pencarian nama kos bersifat case-insensitive (`mel` = `MEL`).
- Tombol clear pencarian dan empty state (`Kos tidak ditemukan`) jika tidak ada hasil.
- Tombol favorit berbentuk ikon hati pada tiap kartu (`setState` lokal di memori).

## Cara Menjalankan

```bash
flutter pub get
flutter run -d chrome
# atau pilih perangkat Android:
flutter devices
flutter run
```

## Pengujian

```bash
flutter analyze
flutter test
```

Widget test di `test/widget_test.dart` mencakup: menampilkan 6 data kos, pencarian `"mel"`, pencarian `"MEL"` (case-insensitive), empty state untuk `"xyz"`, toggle favorit dua kali (on -> off), tombol clear pencarian, dan format harga Rupiah.

## Catatan State

State favorit disimpan di memori (`Set<String>`) sehingga kembali kosong ketika aplikasi dimulai ulang. Penyimpanan permanen merupakan pengembangan lanjutan.
