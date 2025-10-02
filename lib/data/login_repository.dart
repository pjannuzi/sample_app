class LoginRepository {
  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    if (email.contains('@') && password == '123') {
      return true;
    }

    return false;
  }
}
