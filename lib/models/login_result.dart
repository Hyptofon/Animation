sealed class LoginResult {
  const LoginResult();
}

final class LoginSuccess extends LoginResult {
  const LoginSuccess();
}

final class LoginFailure extends LoginResult {
  final String message;

  const LoginFailure({required this.message});
}
