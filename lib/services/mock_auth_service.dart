import '../models/login_result.dart';
import '../constants/app_durations.dart';
import '../constants/app_strings.dart';
import '../constants/auth_constants.dart';
import 'auth_service.dart';

class MockAuthService implements AuthService {
  const MockAuthService();

  @override
  Future<LoginResult> authenticate({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(AppDurations.mockAuthLoading);

    if (email == AuthConstants.validEmail &&
        password == AuthConstants.validPassword) {
      return const LoginSuccess();
    }

    return const LoginFailure(message: AppStrings.invalidCredentials);
  }
}
