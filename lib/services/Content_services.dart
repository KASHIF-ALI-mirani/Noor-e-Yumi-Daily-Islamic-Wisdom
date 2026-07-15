import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:noor_yomi/models/Content_models.dart';

/// ---------------------------------------------------------------------
/// ContentService — the ONLY class that reads the `hadees`, `sunnah`,
/// and `dua` Firestore collections. Each document has a `dayIndex`
/// (1-365) field assigned by an admin; "today's" item is whichever
/// document matches `dayIndex == dayOfYear`. If nothing matches (e.g.
/// content hasn't been fully populated yet), it falls back to the
/// lowest-indexed document so the Home screen is never empty.
///
/// Read access is public (see firestore.rules) since this is
/// non-sensitive published content — only admins can write it.
/// ---------------------------------------------------------------------
class ContentService {
  ContentService({FirebaseFirestore? firestore})
    : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  int get _dayOfYear {
    final now = DateTime.now();
    return now.difference(DateTime(now.year, 1, 1)).inDays + 1;
  }

  Future<HadeesModel?> getTodayHadees() async {
    final doc = await _fetchByDayIndex('hadees', _dayOfYear);
    return doc == null ? null : HadeesModel.fromSnapshot(doc);
  }

  Future<SunnahModel?> getTodaySunnah() async {
    final doc = await _fetchByDayIndex('sunnah', _dayOfYear);
    return doc == null ? null : SunnahModel.fromSnapshot(doc);
  }

  Future<DuaModel?> getTodayDua() async {
    final doc = await _fetchByDayIndex('dua', _dayOfYear);
    return doc == null ? null : DuaModel.fromSnapshot(doc);
  }

  Future<DocumentSnapshot<Map<String, dynamic>>?> _fetchByDayIndex(
    String collection,
    int dayIndex,
  ) async {
    final exact = await _db
        .collection(collection)
        .where('dayIndex', isEqualTo: dayIndex)
        .limit(1)
        .get();
    if (exact.docs.isNotEmpty) return exact.docs.first;

    // Fallback: content for this exact day hasn't been added yet —
    // show the earliest available entry instead of a blank screen.
    final fallback = await _db
        .collection(collection)
        .orderBy('dayIndex')
        .limit(1)
        .get();
    return fallback.docs.isEmpty ? null : fallback.docs.first;
  }
}
