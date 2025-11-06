// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';



import 'package:project7/main.dart';
import 'package:project7/about_page.dart';
import 'package:project7/contact_page.dart';

void main() {
  testWidgets('Navigasi ke About Page dan cek pesan', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        initialRoute: '/',
        routes: {
          '/': (context) => HomePage(),
          '/about': (context) => AboutPage(),
          '/contact': (context) => ContactPage(),
        },
      ),
    );

    // Pastikan tombol "Go to About" ada
    expect(find.text('Go to About'), findsOneWidget);

    // Tap tombol "Go to About"
    await tester.tap(find.text('Go to About'));
    await tester.pumpAndSettle();

    // Cek pesan di About Page
    expect(find.text('Selamat datang di About Page!'), findsOneWidget);
  });
}
