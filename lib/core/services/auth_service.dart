import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  FirebaseAuth? get _auth {
    try {
      return FirebaseAuth.instance;
    } catch (_) {
      return null;
    }
  }

  Future<void> signInWithEmail(String email, String password) async {
    final auth = _auth;
    if (auth == null) {
      await Future<void>.delayed(const Duration(milliseconds: 700));
      return;
    }
    await auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signUpWithEmail(String email, String password) async {
    final auth = _auth;
    if (auth == null) {
      await Future<void>.delayed(const Duration(milliseconds: 700));
      return;
    }
    await auth.createUserWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signInWithGoogle() async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
  }

  Future<void> signOut() async {
    await _auth?.signOut();
  }
}
