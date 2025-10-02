import 'package:flutter/material.dart';
import '../../shared/utils/breakpoints.dart';

class AdaptiveTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool obscureText;

  const AdaptiveTextField({
    super.key,
    required this.controller,
    required this.label,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    final width = context.isDesktop
        ? 400.0
        : context.isTablet
        ? 300.0
        : double.infinity;

    return SizedBox(
      width: width,
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}
