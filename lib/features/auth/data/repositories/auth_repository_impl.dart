import '../../../../core/services/auth_service.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._authService);

  final AuthService _authService;

  @override
  Future<void> googleLogin() => _authService.signInWithGoogle();

  @override
  Future<void> login(String email, String password) {
    return _authService.signInWithEmail(email, password);
  }

  @override
  Future<void> logout() => _authService.signOut();

  @override
  Future<void> signup(String email, String password) {
    return _authService.signUpWithEmail(email, password);
  }
}
