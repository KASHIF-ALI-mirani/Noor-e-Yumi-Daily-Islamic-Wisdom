import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

/// ---------------------------------------------------------------------
/// FirestoreService — the ONLY class allowed to talk to Cloud Firestore
/// directly for user profile data. Keeping DB access behind a service
/// (instead of calling FirebaseFirestore.instance from inside widgets)
/// makes the code testable and keeps the "users" collection name and
/// document shape defined in exactly one place.
///
/// Pair this with the Firestore security rules in firestore.rules so a
/// signed-in user can only read/write their OWN document — this class
/// enforces good structure client-side, but real security is enforced
/// server-side by those rules, which cannot be bypassed by a modified
/// client.
/// ---------------------------------------------------------------------
class FirestoreService {
  FirestoreService({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _users =>
      _db.collection('users');

  Future<void> createUserProfile(UserModel user) async {
    try {
      await _users.doc(user.uid).set(user.toMap());
    } catch (_) {
      throw Exception('Profile save nahin ho saka. Dobara koshish karein.');
    }
  }

  Future<UserModel?> getUserProfile(String uid) async {
    final doc = await _users.doc(uid).get();
    if (!doc.exists) return null;
    return UserModel.fromSnapshot(doc);
  }

  Stream<UserModel?> watchUserProfile(String uid) {
    return _users.doc(uid).snapshots().map(
          (doc) => doc.exists ? UserModel.fromSnapshot(doc) : null,
        );
  }

  Future<void> deleteUserProfile(String uid) async {
    await _users.doc(uid).delete();
  }
}