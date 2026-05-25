import '../models/login_result.dart';

abstract interface class AuthService {
  Future<LoginResult> authenticate({
    required String email,
    required String password,
  });
}
