import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:unittest/pages/login.dart';

void main() {
  testWidgets('Login form muncul di layar', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    expect(find.byKey(const Key('emailField')), findsOneWidget);
    expect(find.byKey(const Key('passwordField')), findsOneWidget);
    expect(find.byKey(const Key('loginButton')), findsOneWidget);
  });

  testWidgets('User bisa isi email & password, dan tekan tombol', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    await tester.enterText(find.byKey(const Key('emailField')), 'test@gmail.com');
    expect(find.text('test@gmail.com'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('passwordField')), '123456');
    expect(find.text('123456'), findsOneWidget);

    await tester.tap(find.byKey(const Key('loginButton')));
  });
}