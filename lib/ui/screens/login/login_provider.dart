import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/login_repository.dart';
import '../../../shared/providers/auth_provider.dart';

final loginProvider = StateNotifierProvider<LoginNotifier, bool>(
  (ref) => LoginNotifier(ref),
);

class LoginNotifier extends StateNotifier<bool> {
  LoginNotifier(this.ref) : super(false);

  final Ref ref;
  final _repo = LoginRepository();

  Future<void> login(String email, String password) async {
    state = true;
    final success = await _repo.login(email, password);
    if (success) {
      ref.read(authProvider.notifier).login(); // 🔑 ativa login global
    }
    state = false;
  }
}
