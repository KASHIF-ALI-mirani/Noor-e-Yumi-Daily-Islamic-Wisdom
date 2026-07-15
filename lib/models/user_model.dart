import 'package:cloud_firestore/cloud_firestore.dart';

/// ---------------------------------------------------------------------
/// UserModel — the shape of a document in the `users` Firestore
/// collection. Keeping this as its own class (instead of raw Maps
/// scattered across the app) prevents typos in field names and makes
/// it trivial to change the schema in one place later.
/// ---------------------------------------------------------------------
class UserModel {
  final String uid;
  final String name;
  final String email;
  final DateTime? createdAt;

  const UserModel({
    required this.uid,
    required this.name,
    required this.email,
    this.createdAt,
  });

  /// Data sent TO Firestore. Never include the password here —
  /// Firebase Auth stores credentials separately and securely; the
  /// Firestore "users" doc is only a public-ish profile record.
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  /// Builds a UserModel FROM a Firestore document snapshot.
  /// Defensive against missing/malformed fields so a corrupt or
  /// partially-written document can never crash the UI.
  factory UserModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? const {};
    final ts = data['createdAt'];
    return UserModel(
      uid: doc.id,
      name: (data['name'] as String?)?.trim() ?? '',
      email: (data['email'] as String?)?.trim() ?? '',
      createdAt: ts is Timestamp ? ts.toDate() : null,
    );
  }
}