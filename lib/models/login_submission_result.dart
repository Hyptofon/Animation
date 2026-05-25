sealed class LoginSubmissionResult {
  const LoginSubmissionResult();
}

final class LoginSubmissionIgnored extends LoginSubmissionResult {
  const LoginSubmissionIgnored();
}

final class LoginSubmissionError extends LoginSubmissionResult {
  final String message;

  const LoginSubmissionError({required this.message});
}

final class LoginSubmissionSuccess extends LoginSubmissionResult {
  final String email;

  const LoginSubmissionSuccess({required this.email});
}
