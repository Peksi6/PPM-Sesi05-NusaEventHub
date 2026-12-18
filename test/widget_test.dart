import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tugas_sesi_5/main.dart';

void main() {
  testWidgets('NusaEvent Hub menampilkan halaman utama', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('NusaEvent Hub'), findsOneWidget);
    expect(find.text('Seminar'), findsOneWidget);
    expect(find.text('Galeri'), findsOneWidget);
    expect(find.text('Tiket'), findsOneWidget);
    expect(find.text('Artificial Intelligence for the Future'), findsOneWidget);
  });

  testWidgets('Filter kategori seminar berfungsi', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Filter'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('AI').last);
    await tester.pumpAndSettle();

    expect(find.text('Artificial Intelligence for the Future'), findsOneWidget);

    expect(find.text('Flutter Mobile Development'), findsNothing);
  });

  testWidgets('Navigasi halaman galeri berfungsi', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Galeri'));
    await tester.pumpAndSettle();

    expect(find.text('Galeri Poster'), findsOneWidget);
  });

  testWidgets('Halaman tiket kosong ditampilkan', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Tiket'));
    await tester.pumpAndSettle();

    expect(find.text('Belum Ada Tiket'), findsOneWidget);
  });

  testWidgets('Dark Mode dan Light Mode berfungsi', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );

    await tester.tap(find.byIcon(Icons.light_mode));
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.light,
    );
  });
}
