import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/auth/presentation/models/change_password_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/models/register_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/models/reset_password_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/models/sign_in_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/change_password_view.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/forgot_password_view.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/register_view.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/reset_password_view.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/sign_in_view.dart';

import '../../../../helpers/layout_matrix.dart';
import '../../../../helpers/pump_app.dart';
import '../../fixtures/auth_fixtures.dart';

void _noop() {}

Finder field(String label) => find.byWidgetPredicate(
  (widget) => widget is Semantics && widget.properties.label == label,
);

/// The text input under the label [label].
Finder input(String label) => find.descendant(
  of: find.ancestor(of: field(label), matching: find.byType(MergeSemantics)),
  matching: find.byType(EditableText),
);

Future<void> enter(WidgetTester tester, String label, String text) =>
    tester.enterText(input(label), text);

SignInView signIn({
  ValueChanged<SignInFormData>? onSubmit,
  String? initialEmail,
  String? initialPassword,
  bool isSubmitting = false,
  String? errorMessage,
  String? noticeMessage,
  Map<String, String> fieldErrors = const {},
}) => SignInView(
  onSubmit: onSubmit ?? (_) {},
  onForgotPassword: _noop,
  onCreateBusiness: _noop,
  initialEmail: initialEmail,
  initialPassword: initialPassword,
  isSubmitting: isSubmitting,
  errorMessage: errorMessage,
  noticeMessage: noticeMessage,
  fieldErrors: fieldErrors,
);

/// Lets a test change the View's inputs while keeping its form state, as a
/// controller rebuild does.
class _Host extends StatefulWidget {
  const _Host({required this.builder, super.key});

  final Widget Function({
    required bool isSubmitting,
    required Map<String, String> errors,
  })
  builder;

  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  bool isSubmitting = false;
  Map<String, String> errors = const {};

  void update({
    required bool submitting,
    required Map<String, String> fieldErrors,
  }) => setState(() {
    isSubmitting = submitting;
    errors = fieldErrors;
  });

  @override
  Widget build(BuildContext context) =>
      widget.builder(isSubmitting: isSubmitting, errors: errors);
}

void main() {
  group('SignInView', () {
    testLayoutMatrix('SignInView', signIn);
    testLayoutMatrix(
      'SignInView with messages',
      () => signIn(
        errorMessage: longMessage,
        noticeMessage: longMessage,
        fieldErrors: const {'email': longMessage, 'password': longMessage},
      ),
    );

    testWidgets('submits trimmed email and the exact password', (tester) async {
      SignInFormData? data;
      await tester.pumpApp(signIn(onSubmit: (d) => data = d));
      await enter(tester, 'Email', '  owner@example.com ');
      await enter(tester, 'Password', ' pass word ');
      await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
      expect(data?.email, 'owner@example.com');
      expect(data?.password, ' pass word ');
    });

    testWidgets('prefills and submits initialEmail and initialPassword', (
      tester,
    ) async {
      SignInFormData? data;
      await tester.pumpApp(
        signIn(
          initialEmail: 'owner@heavenarchitecture.local',
          initialPassword: 'Owner@12345',
          onSubmit: (d) => data = d,
        ),
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
      expect(data?.email, 'owner@heavenarchitecture.local');
      expect(data?.password, 'Owner@12345');
    });

    testWidgets('does not submit an invalid form', (tester) async {
      SignInFormData? data;
      await tester.pumpApp(signIn(onSubmit: (d) => data = d));
      await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
      await tester.pump();
      expect(data, isNull);
      expect(find.text('Enter your email address.'), findsOneWidget);
      expect(find.text('Enter your password.'), findsOneWidget);
    });

    testWidgets('Enter in the password field submits', (tester) async {
      SignInFormData? data;
      await tester.pumpApp(signIn(onSubmit: (d) => data = d));
      await enter(tester, 'Email', 'owner@example.com');
      await enter(tester, 'Password', 'secret123');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      expect(data, isNotNull);
    });

    testWidgets('disables submit in flight and ignores Enter', (tester) async {
      var submits = 0;
      await tester.pumpApp(
        signIn(isSubmitting: true, onSubmit: (_) => submits++),
      );
      final button = tester.widget<FilledButton>(find.byType(FilledButton));
      expect(button.onPressed, isNull);
      await enter(tester, 'Email', 'owner@example.com');
      await enter(tester, 'Password', 'secret123');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      expect(submits, 0);
    });

    testWidgets('shows the error and the notice', (tester) async {
      await tester.pumpApp(
        signIn(errorMessage: 'Invalid email or password.', noticeMessage: 'Hi'),
      );
      expect(find.text('Invalid email or password.'), findsOneWidget);
      expect(find.text('Hi'), findsOneWidget);
    });

    testWidgets('keeps input when an error arrives', (tester) async {
      final key = GlobalKey<_HostState>();
      await tester.pumpApp(
        _Host(
          key: key,
          builder: ({required isSubmitting, required errors}) =>
              signIn(isSubmitting: isSubmitting, fieldErrors: errors),
        ),
      );
      await enter(tester, 'Email', 'owner@example.com');
      key.currentState!.update(submitting: true, fieldErrors: const {});
      await tester.pump();
      key.currentState!.update(
        submitting: false,
        fieldErrors: const {'email': 'Not allowed'},
      );
      await tester.pump();
      expect(find.text('owner@example.com'), findsOneWidget);
      expect(find.text('Not allowed'), findsOneWidget);
    });

    testWidgets('an edited field drops its server error and can resubmit', (
      tester,
    ) async {
      SignInFormData? data;
      await tester.pumpApp(
        signIn(
          onSubmit: (d) => data = d,
          fieldErrors: const {'email': 'Not allowed'},
        ),
      );
      await enter(tester, 'Email', 'other@example.com');
      await enter(tester, 'Password', 'secret123');
      await tester.pump();
      expect(find.text('Not allowed'), findsNothing);
      await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
      expect(data?.email, 'other@example.com');
    });

    testWidgets('the same server error can return after a retry', (
      tester,
    ) async {
      const error = {'email': 'Not allowed'};
      final key = GlobalKey<_HostState>();
      await tester.pumpApp(
        _Host(
          key: key,
          builder: ({required isSubmitting, required errors}) =>
              signIn(isSubmitting: isSubmitting, fieldErrors: errors),
        ),
      );
      key.currentState!.update(submitting: false, fieldErrors: error);
      await tester.pump();
      await enter(tester, 'Email', 'x@y.z');
      await tester.pump();
      expect(find.text('Not allowed'), findsNothing);
      key.currentState!.update(submitting: true, fieldErrors: error);
      await tester.pump();
      key.currentState!.update(submitting: false, fieldErrors: error);
      await tester.pump();
      expect(find.text('Not allowed'), findsOneWidget);
    });

    testWidgets('links fire their callbacks', (tester) async {
      var forgot = 0;
      var create = 0;
      await tester.pumpApp(
        SignInView(
          onSubmit: (_) {},
          onForgotPassword: () => forgot++,
          onCreateBusiness: () => create++,
        ),
      );
      await tester.tap(find.text('Forgot password?'));
      await tester.tap(find.text('Create a business'));
      expect((forgot, create), (1, 1));
    });

    testWidgets('the password toggle is named and works', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpApp(signIn());
      bool obscured() =>
          tester.widget<EditableText>(input('Password')).obscureText;
      expect(obscured(), isTrue);
      // A separate node, so it stays a button rather than merging into the
      // text field beside it.
      final toggle = tester.getSemantics(find.byType(IconButton));
      final textField = tester.getSemantics(input('Password'));
      expect(toggle.getSemanticsData().tooltip, 'Show password');
      expect(toggle.id, isNot(textField.id));
      await tester.tap(find.byTooltip('Show password'));
      await tester.pump();
      expect(obscured(), isFalse);
      expect(find.byTooltip('Hide password'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('title is a heading', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpApp(signIn());
      expect(
        tester.getSemantics(find.text('Sign in').first),
        matchesSemantics(label: 'Sign in', isHeader: true),
      );
      handle.dispose();
    });

    testWidgets('sets autofill hints for password managers', (tester) async {
      await tester.pumpApp(signIn());
      expect(
        tester.widget<EditableText>(input('Email')).autofillHints,
        contains(AutofillHints.email),
      );
      expect(
        tester.widget<EditableText>(input('Password')).autofillHints,
        contains(AutofillHints.password),
      );
    });

    testWidgets('leaving the form cancels autofill', (tester) async {
      await tester.pumpApp(signIn());
      expect(
        tester
            .widget<AutofillGroup>(find.byType(AutofillGroup))
            .onDisposeAction,
        AutofillContextAction.cancel,
      );
    });
  });

  group('RegisterView', () {
    RegisterView view({
      ValueChanged<RegisterFormData>? onSubmit,
      Map<String, String> fieldErrors = const {},
      String? errorMessage,
    }) => RegisterView(
      onSubmit: onSubmit ?? (_) {},
      onBackToSignIn: _noop,
      fieldErrors: fieldErrors,
      errorMessage: errorMessage,
    );

    Future<void> fill(WidgetTester tester) async {
      await enter(tester, 'Business name', ' Site Works ');
      await enter(tester, 'Full name', ' Asha Menon ');
      await enter(tester, 'Email', 'asha@example.com');
      await enter(tester, 'Password', 'secret123');
    }

    Future<void> tapCreate(WidgetTester tester) async {
      final button = find.widgetWithText(FilledButton, 'Create business');
      await tester.ensureVisible(button);
      await tester.pump();
      await tester.tap(button);
    }

    testLayoutMatrix('RegisterView', view);
    testLayoutMatrix(
      'RegisterView with errors',
      () => view(
        errorMessage: longMessage,
        fieldErrors: const {'email': longMessage},
      ),
    );

    testWidgets('submits trimmed values and omits a blank phone', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      RegisterFormData? data;
      await tester.pumpApp(view(onSubmit: (d) => data = d));
      await fill(tester);
      await tapCreate(tester);
      expect(data?.businessName, 'Site Works');
      expect(data?.fullName, 'Asha Menon');
      expect(data?.phone, isNull);
    });

    testWidgets('includes a phone when given', (tester) async {
      tester.view.physicalSize = const Size(1280, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      RegisterFormData? data;
      await tester.pumpApp(view(onSubmit: (d) => data = d));
      await fill(tester);
      await enter(tester, 'Phone (optional)', '98765 43210');
      await tapCreate(tester);
      expect(data?.phone, '98765 43210');
    });

    testWidgets('enforces the 8 character minimum', (tester) async {
      tester.view.physicalSize = const Size(1280, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      RegisterFormData? data;
      await tester.pumpApp(view(onSubmit: (d) => data = d));
      await fill(tester);
      await enter(tester, 'Password', 'short');
      await tapCreate(tester);
      await tester.pump();
      expect(data, isNull);
      expect(find.text('Use at least 8 characters.'), findsOneWidget);
    });

    testWidgets('shows a duplicate email on the Email field', (tester) async {
      await tester.pumpApp(
        view(
          fieldErrors: const {
            'email': 'An account with this email already exists.',
          },
        ),
      );
      expect(
        find.text('An account with this email already exists.'),
        findsOneWidget,
      );
    });
  });

  group('ForgotPasswordView', () {
    ForgotPasswordView view({
      ValueChanged<String>? onSubmit,
      bool isSent = false,
      VoidCallback? onEnterCode,
      String? errorMessage,
    }) => ForgotPasswordView(
      onSubmit: onSubmit ?? (_) {},
      onEnterCode: onEnterCode ?? _noop,
      onBackToSignIn: _noop,
      isSent: isSent,
      errorMessage: errorMessage,
    );

    testLayoutMatrix('ForgotPasswordView', view);
    testLayoutMatrix('ForgotPasswordView sent', () => view(isSent: true));
    testLayoutMatrix(
      'ForgotPasswordView error',
      () => view(errorMessage: longMessage),
    );

    testWidgets('submits the trimmed email', (tester) async {
      String? email;
      await tester.pumpApp(view(onSubmit: (e) => email = e));
      await enter(tester, 'Email', ' owner@example.com ');
      await tester.tap(find.text('Send reset code'));
      expect(email, 'owner@example.com');
    });

    testWidgets('sent state shows only the neutral wording', (tester) async {
      await tester.pumpApp(view(isSent: true));
      expect(find.text(ForgotPasswordView.sentMessage), findsOneWidget);
      expect(ForgotPasswordView.sentMessage, startsWith('If the account'));
      expect(find.byType(EditableText), findsNothing);
    });

    testWidgets('the code screen is reachable before and after sending', (
      tester,
    ) async {
      var opened = 0;
      await tester.pumpApp(view(onEnterCode: () => opened++));
      await tester.tap(find.text('Already have a code?'));
      await tester.pumpApp(view(isSent: true, onEnterCode: () => opened++));
      await tester.tap(find.text('Enter reset code'));
      expect(opened, 2);
    });
  });

  group('ResetPasswordView', () {
    ResetPasswordView view({
      ValueChanged<ResetPasswordFormData>? onSubmit,
      VoidCallback? onRequestNewCode,
      String initialEmail = '',
      bool isComplete = false,
      Map<String, String> fieldErrors = const {},
    }) => ResetPasswordView(
      onSubmit: onSubmit ?? (_) {},
      onRequestNewCode: onRequestNewCode ?? _noop,
      onBackToSignIn: _noop,
      initialEmail: initialEmail,
      isComplete: isComplete,
      fieldErrors: fieldErrors,
    );

    testLayoutMatrix('ResetPasswordView', view);
    testLayoutMatrix(
      'ResetPasswordView complete',
      () => view(isComplete: true),
    );
    testLayoutMatrix(
      'ResetPasswordView errors',
      () => view(fieldErrors: const {'token': longMessage}),
    );

    testWidgets('prefills the email and keeps it editable', (tester) async {
      await tester.pumpApp(view(initialEmail: 'owner@example.com'));
      expect(find.text('owner@example.com'), findsOneWidget);
      expect(tester.widget<EditableText>(input('Email')).readOnly, isFalse);
    });

    testWidgets('submits a trimmed code', (tester) async {
      tester.view.physicalSize = const Size(1280, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      ResetPasswordFormData? data;
      await tester.pumpApp(view(onSubmit: (d) => data = d));
      await enter(tester, 'Email', 'owner@example.com');
      await enter(tester, 'Reset code', '  abc123  ');
      await enter(tester, 'New password', 'secret123');
      await tester.tap(find.widgetWithText(FilledButton, 'Reset password'));
      expect(data?.token, 'abc123');
      expect(data?.newPassword, 'secret123');
    });

    testWidgets('shows the API token error on Reset code', (tester) async {
      await tester.pumpApp(
        view(
          fieldErrors: const {
            'token': 'Reset token is invalid or has expired.',
          },
        ),
      );
      expect(
        find.text('Reset token is invalid or has expired.'),
        findsOneWidget,
      );
    });

    testWidgets('says how long a code lasts', (tester) async {
      await tester.pumpApp(view());
      expect(find.textContaining('1 hour'), findsOneWidget);
    });

    testWidgets('offers a new code', (tester) async {
      tester.view.physicalSize = const Size(1280, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      var requests = 0;
      await tester.pumpApp(view(onRequestNewCode: () => requests++));
      await tester.tap(find.text('Request a new code'));
      expect(requests, 1);
    });

    testWidgets('complete state says all devices are signed out', (
      tester,
    ) async {
      await tester.pumpApp(view(isComplete: true));
      expect(find.textContaining('all devices'), findsOneWidget);
    });
  });

  group('ChangePasswordView', () {
    ChangePasswordView view({
      ValueChanged<ChangePasswordFormData>? onSubmit,
      VoidCallback? onSignInAgain,
      bool isComplete = false,
      Map<String, String> fieldErrors = const {},
    }) => ChangePasswordView(
      onSubmit: onSubmit ?? (_) {},
      onCancel: _noop,
      onSignInAgain: onSignInAgain ?? _noop,
      isComplete: isComplete,
      fieldErrors: fieldErrors,
    );

    testLayoutMatrix('ChangePasswordView', () => Scaffold(body: view()));
    testLayoutMatrix(
      'ChangePasswordView complete',
      () => Scaffold(body: view(isComplete: true)),
    );

    testWidgets('submits both passwords exactly', (tester) async {
      tester.view.physicalSize = const Size(1280, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      ChangePasswordFormData? data;
      await tester.pumpApp(Scaffold(body: view(onSubmit: (d) => data = d)));
      await enter(tester, 'Current password', 'old');
      await enter(tester, 'New password', 'secret123');
      await tester.tap(find.widgetWithText(FilledButton, 'Change password'));
      expect(data?.currentPassword, 'old');
      expect(data?.newPassword, 'secret123');
    });

    testWidgets('shows a wrong current password on its field', (tester) async {
      await tester.pumpApp(
        Scaffold(
          body: view(
            fieldErrors: const {
              'currentPassword': 'Current password is incorrect.',
            },
          ),
        ),
      );
      expect(find.text('Current password is incorrect.'), findsOneWidget);
    });

    testWidgets('warns before and asks to sign in after', (tester) async {
      var again = 0;
      await tester.pumpApp(Scaffold(body: view()));
      expect(find.textContaining('signs you out'), findsOneWidget);
      await tester.pumpApp(
        Scaffold(
          body: view(isComplete: true, onSignInAgain: () => again++),
        ),
      );
      await tester.tap(find.text('Sign in again'));
      expect(again, 1);
    });
  });
}
