import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uniserve_unimas/main.dart';
import 'package:uniserve_unimas/pages/home_page.dart';
import 'package:uniserve_unimas/pages/login_page.dart';
import 'package:uniserve_unimas/pages/register_page.dart';
import 'package:uniserve_unimas/pages/service_page.dart';
import 'package:uniserve_unimas/services/auth_service.dart';
import 'package:uniserve_unimas/services/service_repository.dart';

void main() {
  testWidgets('HomePage displays app title and auth buttons', (tester) async {
    await tester.pumpWidget(const UniServeApp(home: HomePage()));

    expect(find.text('UniServe UNIMAS'), findsOneWidget);
    expect(find.text('New User Account'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('RegisterPage validates email and matching passwords', (
    tester,
  ) async {
    final mockAuth = MockFirebaseAuth();
    await tester.pumpWidget(
      UniServeApp(
        home: RegisterPage(authService: AuthService(auth: mockAuth)),
      ),
    );

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'invalid-email',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      '123456',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Confirm Password'),
      '654321',
    );

    await tester.tap(find.text('Create Account'));
    await tester.pump();

    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(find.text('Passwords do not match.'), findsOneWidget);
  });

  testWidgets('LoginPage validates empty fields', (tester) async {
    final mockAuth = MockFirebaseAuth();
    await tester.pumpWidget(
      UniServeApp(
        home: LoginPage(authService: AuthService(auth: mockAuth)),
      ),
    );

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pump();

    expect(find.text('Email is required.'), findsOneWidget);
    expect(find.text('Password is required.'), findsOneWidget);
  });

  testWidgets('ServicePage supports Create, Read, Update, and Delete', (
    tester,
  ) async {
    final mockAuth = MockFirebaseAuth(
      signedIn: true,
      mockUser: MockUser(email: 'student@unimas.my'),
    );
    final fakeFirestore = FakeFirebaseFirestore();

    await tester.pumpWidget(
      UniServeApp(
        home: ServicePage(
          authService: AuthService(auth: mockAuth),
          serviceRepository: ServiceRepository(firestore: fakeFirestore),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Empty state
    expect(find.text('No campus services yet'), findsOneWidget);

    // CREATE
    await tester.tap(find.text('Add Service'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Service Title'),
      'ICT Helpdesk',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Description'),
      'Campus Wi-Fi and laptop support',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    // READ
    expect(find.text('ICT Helpdesk'), findsOneWidget);
    expect(find.text('Campus Wi-Fi and laptop support'), findsOneWidget);

    // UPDATE
    await tester.tap(find.byTooltip('Edit'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Service Title'),
      'CITDS Helpdesk',
    );
    await tester.tap(find.text('Update'));
    await tester.pumpAndSettle();

    expect(find.text('CITDS Helpdesk'), findsOneWidget);

    // DELETE (with confirmation dialog)
    await tester.tap(find.byTooltip('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Delete Service'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();

    expect(find.text('CITDS Helpdesk'), findsNothing);
    expect(find.text('No campus services yet'), findsOneWidget);
  });
}
