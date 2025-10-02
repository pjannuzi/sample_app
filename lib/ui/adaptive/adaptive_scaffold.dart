import 'package:flutter/material.dart';
import 'package:sample_app/shared/utils/breakpoints.dart';

class AdaptiveScaffold extends StatelessWidget {
  final Widget child;
  final Widget? sideWidget; // usado no desktop

  const AdaptiveScaffold({super.key, required this.child, this.sideWidget});

  @override
  Widget build(BuildContext context) {
    if (context.isDesktop && sideWidget != null) {
      return Scaffold(
        body: Row(
          children: [
            Expanded(child: sideWidget!),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 500),
                  child: child,
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Mobile / Tablet
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: context.isTablet ? 400 : double.infinity,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
