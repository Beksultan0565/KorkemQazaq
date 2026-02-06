import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:korkemqazaq/home.dart';

class TestHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return _FakeHttpClient();
  }
}

class _FakeHttpClient implements HttpClient {
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  final mockUser = {
    'username': 'Test User',
    'email': 'test@mail.com',
    'avatarUrl': 'https://fake.url/image.png',
  };

  setUpAll(() {
    HttpOverrides.global = TestHttpOverrides();
  });

  tearDownAll(() {
    HttpOverrides.global = null;
  });

  Widget createWidget() {
    return MaterialApp(home: HomePage(user: mockUser));
  }

  testWidgets('HomePage renders without crash', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 2400));

    await tester.pumpWidget(createWidget());
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(HomePage), findsOneWidget);
  });

  testWidgets('Username is shown', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 2400));

    await tester.pumpWidget(createWidget());
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Test User'), findsOneWidget);
  });

  testWidgets('Bottom navigation labels exist', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 2400));

    await tester.pumpWidget(createWidget());
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Бас бет'), findsOneWidget);
    expect(find.text('Галерея'), findsOneWidget);
    expect(find.text('Таңдаулы'), findsOneWidget);
    expect(find.text('Профиль'), findsOneWidget);
  });
}
