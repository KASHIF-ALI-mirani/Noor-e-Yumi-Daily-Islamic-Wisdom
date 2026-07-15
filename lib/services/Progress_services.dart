import 'package:cloud_firestore/cloud_firestore.dart';

/// Snapshot of one user's progress through the 365-day journey.
class UserProgress {
  final int currentDay; // 1..365, how many days of content they've reached
  final int streakDays; // consecutive days opened
  final DateTime? lastActiveDate;

  const UserProgress({
    required this.currentDay,
    required this.streakDays,
    this.lastActiveDate,
  });

  factory UserProgress.fromMap(Map<String, dynamic>? d) {
    if (d == null) return const UserProgress(currentDay: 1, streakDays: 0);
    final ts = d['lastActiveDate'];
    return UserProgress(
      currentDay: (d['currentDay'] as num?)?.toInt() ?? 1,
      streakDays: (d['streakDays'] as num?)?.toInt() ?? 0,
      lastActiveDate: ts is Timestamp ? ts.toDate() : null,
    );
  }
}

/// ---------------------------------------------------------------------
/// ProgressService — the ONLY class that reads/writes a user's streak
/// and day-count fields, stored as a sub-map on their own
/// `users/{uid}` document (never on any other user's document — see
/// firestore.rules, which only allows a user to write their own doc).
/// ---------------------------------------------------------------------
class ProgressService {
  ProgressService({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  DocumentReference<Map<String, dynamic>> _userDoc(String uid) =>
      _db.collection('users').doc(uid);

  Future<UserProgress> getProgress(String uid) async {
    final doc = await _userDoc(uid).get();
    return UserProgress.fromMap(doc.data());
  }

  /// Call once when the Home screen loads. Bumps the streak if the user
  /// was last active yesterday, resets it if they missed a day, and
  /// leaves it untouched if they've already opened the app today.
  /// Runs in a transaction so concurrent app opens (e.g. two devices)
  /// can't corrupt the streak count.
  Future<UserProgress> recordDailyVisit(String uid) async {
    return _db.runTransaction<UserProgress>((tx) async {
      final ref = _userDoc(uid);
      final snap = await tx.get(ref);
      final existing = UserProgress.fromMap(snap.data());

      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final last = existing.lastActiveDate;
      final lastDay = last == null ? null : DateTime(last.year, last.month, last.day);

      if (lastDay != null && lastDay == today) {
        // Already recorded today — no change needed.
        return existing;
      }

      final wasYesterday =
          lastDay != null && today.difference(lastDay).inDays == 1;

      final newStreak = wasYesterday ? existing.streakDays + 1 : 1;
      final newDay = (existing.currentDay < 365) ? existing.currentDay + 1 : 365;

      tx.set(
        ref,
        {
          'currentDay': newDay,
          'streakDays': newStreak,
          'lastActiveDate': Timestamp.fromDate(today),
        },
        SetOptions(merge: true),
      );

      return UserProgress(currentDay: newDay, streakDays: newStreak, lastActiveDate: today);
    });
  }
}