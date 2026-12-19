import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:sela/main.dart';

void main() {
  Future<void> openTherapistSignIn(WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Therapist'));
    await tester.pumpAndSettle();
  }

  testWidgets('splash and onboarding reach role selection', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.bySemanticsLabel('Sela'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pumpAndSettle();
    expect(find.text('One connected circle of care'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Make every voice count'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Small moments, meaningful progress'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Choose Your role'), findsOneWidget);
    expect(find.text('Therapist'), findsOneWidget);
    expect(find.text('Child'), findsOneWidget);
    expect(find.text('Teacher'), findsOneWidget);
  });

  testWidgets('child and teacher roles open username sign-in', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Child'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Sign in with the username and password your therapist gave you',
      ),
      findsOneWidget,
    );
    expect(find.text('Your username'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Teacher'));
    await tester.pumpAndSettle();
    expect(find.text('Your username'), findsOneWidget);
  });

  testWidgets('sign-in opens the sign-up form with validation', (tester) async {
    await openTherapistSignIn(tester);

    expect(find.text('Welcome Back'), findsOneWidget);
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    expect(find.text('Join our care circle'), findsOneWidget);
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter your name.'), findsOneWidget);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Noor Therapist');
    await tester.enterText(fields.at(1), 'noor@example.com');
    await tester.enterText(fields.at(2), 'password123');
    await tester.enterText(fields.at(3), 'password123');
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();
    expect(find.text('Verify your email'), findsOneWidget);
  });

  testWidgets('forgot-password flow gates verification on four digits', (
    tester,
  ) async {
    await openTherapistSignIn(tester);

    await tester.tap(find.text('Forgot Password?'));
    await tester.pumpAndSettle();
    expect(find.text("We'll send a reset code to your email."), findsOneWidget);

    await tester.tap(find.text('Back to sign in'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Forgot Password?'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).first,
      'therapist@example.com',
    );
    await tester.tap(find.text('Send Code'));
    await tester.pumpAndSettle();
    expect(find.text('Verify your email'), findsOneWidget);

    var verifyButton = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Verify'),
    );
    expect(verifyButton.onPressed, isNull);

    final codeFields = find.byType(TextField);
    expect(codeFields, findsNWidgets(4));
    for (var index = 0; index < 4; index++) {
      await tester.enterText(codeFields.at(index), '${index + 1}');
      await tester.pump();
    }

    verifyButton = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Verify'),
    );
    expect(verifyButton.onPressed, isNotNull);

    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();
    expect(find.text('Create new password'), findsOneWidget);

    final passwordFields = find.byType(TextFormField);
    await tester.enterText(passwordFields.at(0), 'newpassword123');
    await tester.enterText(passwordFields.at(1), 'different123');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Passwords do not match.'), findsOneWidget);

    await tester.enterText(passwordFields.at(1), 'newpassword123');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Demo only: the password was not saved.'), findsOneWidget);
  });
}
