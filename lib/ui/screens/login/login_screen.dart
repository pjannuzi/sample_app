import 'package:flutter/material.dart';
import '../../adaptive/adaptive_scaffold.dart';
import '../../../shared/utils/breakpoints.dart';
import '../../../design/images.dart';
import 'login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      sideWidget: context.isDesktop
          ? Image.asset(AppImages.loginIllustration, fit: BoxFit.cover)
          : null,
      child: const LoginForm(),
    );
  }
}
