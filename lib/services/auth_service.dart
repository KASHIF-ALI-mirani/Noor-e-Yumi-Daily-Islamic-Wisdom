import 'package:firebase_auth/firebase_auth.dart';

/// ---------------------------------------------------------------------
/// AuthFailure — a small, typed error the UI can display safely.
/// We never surface raw FirebaseAuthException messages to the user
/// (they can leak internal details or be inconsistent in tone/language);
/// instead every Firebase error code is mapped to a friendly Roman-Urdu
/// message here, in exactly one place.
/// ---------------------------------------------------------------------
class AuthFailure implements Exception {
  final String message;
  const AuthFailure(this.message);

  @override
  String toString() => message;
}

/// ---------------------------------------------------------------------
/// AuthService — the ONLY class in the app allowed to talk to
/// FirebaseAuth directly. Screens call these methods instead of touching
/// FirebaseAuth.instance themselves. Benefits:
///   • one place to add logging / analytics / rate-limit handling
///   • easy to mock in tests
///   • consistent, safe error messages everywhere
/// ---------------------------------------------------------------------
class AuthService {
  AuthService({FirebaseAuth? firebaseAuth})
      : _auth = firebaseAuth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;

  /// Emits the current user (or null) whenever auth state changes.
  /// Use this to drive an AuthGate / splash-redirect in main.dart instead
  /// of manually tracking login state.
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  User? get currentUser => _auth.currentUser;

  Future<UserCredential> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      // Keep the Auth profile's displayName in sync too (used by
      // FirebaseAuth-aware UI like credential.user!.displayName).
      await credential.user?.updateDisplayName(displayName.trim());
      return credential;
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_mapSignUpError(e.code));
    }
  }

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_mapSignInError(e.code));
    }
  }

  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(_mapSignInError(e.code));
    }
  }

  Future<void> signOut() => _auth.signOut();

  /// Deletes the currently signed-in user's Auth account.
  /// Callers should delete the matching Firestore profile doc first
  /// (see FirestoreService.deleteUserProfile) to avoid orphaned data.
  Future<void> deleteAccount() async {
    final user = _auth.currentUser;
    if (user == null) return;
    try {
      await user.delete();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        throw const AuthFailure(
          'Yeh action karne ke liye dobara login karein.',
        );
      }
      throw const AuthFailure('Account delete nahin ho saka.');
    }
  }

  // -- error mapping -----------------------------------------------------

  String _mapSignUpError(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'Yeh email pehle se registered hai.';
      case 'invalid-email':
        return 'Email address sahi format mein nahin hai.';
      case 'weak-password':
        return 'Password kamzor hai. Mazeed strong password rakhein.';
      case 'operation-not-allowed':
        return 'Abhi naye accounts allow nahin hain. Baad mein koshish karein.';
      case 'network-request-failed':
        return 'Internet connection check karein aur dobara koshish karein.';
      default:
        return 'Account nahin ban saka. Dobara koshish karein.';
    }
  }

  String _mapSignInError(String code) {
    switch (code) {
      case 'user-not-found':
      case 'invalid-credential':
      case 'wrong-password':
        // Intentionally the SAME message for "no such user" and "wrong
        // password" — revealing which one it was lets an attacker
        // enumerate valid emails. This is a standard security practice.
        return 'Email ya password ghalat hai.';
      case 'invalid-email':
        return 'Email address sahi format mein nahin hai.';
      case 'user-disabled':
        return 'Yeh account disable kar diya gaya hai.';
      case 'too-many-requests':
        return 'Bohat zyada koshishein ho gayi hain. Thori dair baad try karein.';
      case 'network-request-failed':
        return 'Internet connection check karein aur dobara koshish karein.';
      default:
        return 'Login nahin ho saka. Dobara koshish karein.';
    }
  }
}