import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sample_app/shared/utils/breakpoints.dart';
import 'package:sample_app/ui/screens/login/login_provider.dart';
import '../../adaptive/adaptive_text_field.dart';

class LoginForm extends ConsumerStatefulWidget {
  const LoginForm({super.key});

  @override
  ConsumerState<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final loading = ref.watch(loginProvider);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AdaptiveTextField(controller: emailController, label: 'Email'),
        const SizedBox(height: 16),
        AdaptiveTextField(
          controller: passwordController,
          label: 'Senha',
          obscureText: true,
        ),
        SizedBox(height: context.isDesktop ? 32 : 16),
        ElevatedButton(
          onPressed: loading
              ? null
              : () async {
                  await ref
                      .read(loginProvider.notifier)
                      .login(emailController.text, passwordController.text);
                },
          child: loading
              ? const CircularProgressIndicator()
              : const Text('Entrar'),
        ),
      ],
    );
  }
}
