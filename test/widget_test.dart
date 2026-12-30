import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kosfinder_mini/main.dart';

void main() {
  testWidgets('Aplikasi dibuka menampilkan 6 data kos', (tester) async {
    await tester.pumpWidget(const KosFinderMini());
    await tester.pumpAndSettle();

    expect(find.byType(Card), findsNWidgets(6));
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Kenanga'), findsOneWidget);
    expect(find.text('Kos Cempaka'), findsOneWidget);
    expect(find.text('Kos Anggrek'), findsOneWidget);
    expect(find.text('Kos Mawar'), findsOneWidget);
    expect(find.text('Kos Teratai'), findsOneWidget);
  });

  testWidgets('Cari mel menampilkan hanya Kos Melati', (tester) async {
    await tester.pumpWidget(const KosFinderMini());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'mel');
    await tester.pump();

    expect(find.byType(Card), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);
  });

  testWidgets('Cari MEL menghasilkan hasil yang sama (case-insensitive)', (
    tester,
  ) async {
    await tester.pumpWidget(const KosFinderMini());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'MEL');
    await tester.pump();

    expect(find.byType(Card), findsOneWidget);
    expect(find.text('Kos Melati'), findsOneWidget);
  });

  testWidgets('Cari xyz menampilkan empty state Kos tidak ditemukan', (
    tester,
  ) async {
    await tester.pumpWidget(const KosFinderMini());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.pump();

    expect(find.byType(Card), findsNothing);
    expect(find.text('Kos tidak ditemukan'), findsOneWidget);
  });

  testWidgets('Klik favorit dua kali mengubah ikon on lalu off', (tester) async {
    await tester.pumpWidget(const KosFinderMini());
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.favorite), findsNothing);
    expect(find.byIcon(Icons.favorite_border), findsNWidgets(6));

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite).first);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsNothing);
    expect(find.byIcon(Icons.favorite_border), findsNWidgets(6));
  });

  testWidgets('Tombol clear menghapus pencarian dan memulihkan 6 data', (
    tester,
  ) async {
    await tester.pumpWidget(const KosFinderMini());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'mel');
    await tester.pump();
    expect(find.byType(Card), findsOneWidget);

    await tester.tap(find.byIcon(Icons.clear));
    await tester.pump();
    expect(find.byType(Card), findsNWidgets(6));
  });

  test('Format harga Rupiah memakai pemisah ribuan', () {
    expect(formatRupiah(750000), '750.000');
    expect(formatRupiah(600000), '600.000');
  });
}
