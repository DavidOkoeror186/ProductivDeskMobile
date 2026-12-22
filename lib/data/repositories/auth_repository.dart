import 'package:firebase_auth/firebase_auth.dart';
import 'package:productiv_mobile/data/repositories/user_repository.dart';

/// Thin wrapper over Firebase Auth. Errors are thrown as [AuthFailure] with a
/// message that can be shown to the user as-is.
class AuthRepository {
  AuthRepository(this._auth, this._users);

  final FirebaseAuth _auth;
  final UserRepository _users;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  User? get currentUser => _auth.currentUser;

  Future<void> signIn({required String email, required String password}) =>
      _guard(() => _auth.signInWithEmailAndPassword(
          email: email.trim(), password: password));

  /// Creates the Auth account, sets its display name and writes the public
  /// `users/{uid}` profile.
  Future<void> signUp({
    required String displayName,
    required String email,
    required String password,
  }) =>
      _guard(() async {
        final cred = await _auth.createUserWithEmailAndPassword(
            email: email.trim(), password: password);
        final user = cred.user!;
        await user.updateDisplayName(displayName);
        await _users.createProfile(user.uid, displayName);
      });

  Future<void> sendPasswordReset(String email) =>
      _guard(() => _auth.sendPasswordResetEmail(email: email.trim()));

  Future<void> signOut() => _auth.signOut();

  /// Updates the name on the Auth account and the public profile.
  Future<void> updateDisplayName(String displayName) => _guard(() async {
        final user = _auth.currentUser!;
        await user.updateDisplayName(displayName);
        await _users.updateDisplayName(user.uid, displayName);
        await user.reload();
      });

  /// Re-authenticates with the current password, then sets the new one.
  Future<void> changePassword({required String currentPassword, required String newPassword}) =>
      _guard(() async {
        final user = _auth.currentUser!;
        final cred = EmailAuthProvider.credential(email: user.email!, password: currentPassword);
        await user.reauthenticateWithCredential(cred);
        await user.updatePassword(newPassword);
      });

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(messageFor(e.code));
    }
  }

  static String messageFor(String code) {
    switch (code) {
      case 'invalid-email':
        return 'That email address doesn\'t look right.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'requires-recent-login':
        return 'For security, log out and back in, then try again.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
      case 'INVALID_LOGIN_CREDENTIALS':
        return 'Email or password is incorrect.';
      case 'email-already-in-use':
        return 'An account already exists for that email.';
      case 'weak-password':
        return 'Choose a stronger password (at least 6 characters).';
      case 'too-many-requests':
        return 'Too many attempts. Wait a moment and try again.';
      case 'network-request-failed':
        return 'No connection. Check your internet and try again.';
      default:
        return 'Something went wrong ($code). Please try again.';
    }
  }
}

class AuthFailure implements Exception {
  const AuthFailure(this.message);
  final String message;
  @override
  String toString() => message;
}
