import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:heavens_architecture/app/router/routes.dart';

/// Frame for the account screens, which sit outside the four destinations:
/// a top bar with a way back to the app.
class AccountPageFrame extends StatelessWidget {
  const AccountPageFrame({required this.title, required this.child, super.key});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: BackButton(
          onPressed: () =>
              context.canPop() ? context.pop() : context.go(AppRoutes.home),
        ),
      ),
      body: SafeArea(child: child),
    );
  }
}
