import 'package:belajarflutter/column_widget.dart';
import 'package:belajarflutter/hello_world.dart';
import 'package:belajarflutter/main.dart';
import 'package:belajarflutter/row_widget.dart';
import 'package:belajarflutter/ui/produk_detail.dart';
import 'package:belajarflutter/ui/produk_form.dart';
import 'package:belajarflutter/ui/produk_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('HelloWorld renders AppBar and Hello World text', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HelloWorld()));

    expect(find.text('Belajar Flutter'), findsOneWidget);
    expect(find.text('Hello World'), findsOneWidget);
  });

  testWidgets('ColumnWidget renders four Kolom labels vertically', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ColumnWidget()));

    expect(find.text('Widget Column'), findsOneWidget);
    expect(find.text('Kolom 1'), findsOneWidget);
    expect(find.text('Kolom 2'), findsOneWidget);
    expect(find.text('Kolom 3'), findsOneWidget);
    expect(find.text('Kolom 4'), findsOneWidget);
  });

  testWidgets('RowWidget renders four Row labels horizontally', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: RowWidget()));

    expect(find.text('Widget Row'), findsOneWidget);
    expect(find.text('Row 1'), findsOneWidget);
    expect(find.text('Row 2'), findsOneWidget);
    expect(find.text('Row 3'), findsOneWidget);
    expect(find.text('Row 4'), findsOneWidget);
  });

  testWidgets('ProdukDetail renders product fields accurately', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ProdukDetail(
          kodeProduk: 'P001',
          namaProduk: 'Laptop',
          hargaProduk: 7500000,
        ),
      ),
    );

    expect(find.text('Detail Produk'), findsOneWidget);
    expect(find.text('Kode Produk : P001'), findsOneWidget);
    expect(find.text('Nama Produk : Laptop'), findsOneWidget);
    expect(find.text('Harga Produk : 7500000'), findsOneWidget);
  });

  testWidgets('ProdukForm accepts input and navigates to ProdukDetail', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ProdukForm()));

    expect(find.text('Form Produk'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextField, 'Kode Produk'),
      'PRD01',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Nama Produk'),
      'Televisi',
    );
    await tester.enterText(find.widgetWithText(TextField, 'Harga'), '1500000');

    await tester.tap(find.widgetWithText(ElevatedButton, 'Simpan'));
    await tester.pumpAndSettle();

    expect(find.byType(ProdukDetail), findsOneWidget);
    expect(find.text('Detail Produk'), findsOneWidget);
    expect(find.text('Kode Produk : PRD01'), findsOneWidget);
    expect(find.text('Nama Produk : Televisi'), findsOneWidget);
    expect(find.text('Harga Produk : 1500000'), findsOneWidget);
  });

  testWidgets(
    'ProdukPage via MyApp displays 3 initial items, opens ProdukDetail on tap, and opens ProdukForm on +',
    (tester) async {
      await tester.pumpWidget(const MyApp());

      expect(find.byType(ProdukPage), findsOneWidget);
      expect(find.text('List Data Produk'), findsOneWidget);
      expect(find.byType(Card), findsNWidgets(3));
      expect(find.text('Kulkas'), findsOneWidget);
      expect(find.text('Playstation'), findsOneWidget);
      expect(find.text('Radio'), findsOneWidget);
      expect(find.text('30000'), findsNWidgets(3));

      // Tap first item -> ProdukDetail
      await tester.tap(find.text('Kulkas'));
      await tester.pumpAndSettle();

      expect(find.byType(ProdukDetail), findsOneWidget);
      expect(find.text('Kode Produk : A001'), findsOneWidget);
      expect(find.text('Nama Produk : Kulkas'), findsOneWidget);
      expect(find.text('Harga Produk : 30000'), findsOneWidget);

      // Navigate back to ProdukPage
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(ProdukPage), findsOneWidget);

      // Tap '+' icon -> ProdukForm
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(find.byType(ProdukForm), findsOneWidget);
      expect(find.text('Form Produk'), findsOneWidget);
    },
  );
}
