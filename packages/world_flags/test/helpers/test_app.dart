import "package:flutter/widgets.dart";

/// A minimal app for the widget tests, with everything that flags could rely on
/// (navigator, media query and localizations), but without a design system.
// ignore: avoid-top-level-members-in-tests, it's a helper of many tests.
class const TestApp({
  // ignore: prefer-widget-private-members, it mirrors the app widgets API.
  required final Widget? home,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => WidgetsApp(
    color: const Color(0xFFFFFFFF),
    home: home,
    pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
      pageBuilder: (routeContext, _, _) => builder(routeContext),
      settings: settings,
    ),
  );
}
