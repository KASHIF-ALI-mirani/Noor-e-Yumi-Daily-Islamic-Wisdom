import 'package:cloud_firestore/cloud_firestore.dart';

/// ---------------------------------------------------------------------
/// Content models for the "365 Library" — one document per day, so the
/// Home screen always has a "today's Hadees / Sunnah / Dua" to show.
/// Each collection document carries a `dayIndex` (1-365) field that an
/// admin assigns; the app looks up `dayIndex == dayOfYear` to find
/// today's content. All parsing is defensive so a missing/malformed
/// field never crashes the UI — it just falls back to an empty string.
/// ---------------------------------------------------------------------

class HadeesModel {
  final String id;
  final String arabic;
  final String urdu;
  final String english;
  final String source;
  final String narrator;
  final String category;
  final int dayIndex;

  const HadeesModel({
    required this.id,
    required this.arabic,
    required this.urdu,
    required this.english,
    required this.source,
    required this.narrator,
    required this.category,
    required this.dayIndex,
  });

  factory HadeesModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? const {};
    return HadeesModel(
      id: doc.id,
      arabic: (d['arabic'] as String?) ?? '',
      urdu: (d['urdu'] as String?) ?? '',
      english: (d['english'] as String?) ?? '',
      source: (d['source'] as String?) ?? '',
      narrator: (d['narrator'] as String?) ?? '',
      category: (d['category'] as String?) ?? '',
      dayIndex: (d['dayIndex'] as num?)?.toInt() ?? 0,
    );
  }
}

class SunnahModel {
  final String id;
  final String title;
  final String urdu;
  final String detail;
  final String source;
  final int dayIndex;

  const SunnahModel({
    required this.id,
    required this.title,
    required this.urdu,
    required this.detail,
    required this.source,
    required this.dayIndex,
  });

  factory SunnahModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? const {};
    return SunnahModel(
      id: doc.id,
      title: (d['title'] as String?) ?? '',
      urdu: (d['urdu'] as String?) ?? '',
      detail: (d['detail'] as String?) ?? '',
      source: (d['source'] as String?) ?? '',
      dayIndex: (d['dayIndex'] as num?)?.toInt() ?? 0,
    );
  }
}

class DuaModel {
  final String id;
  final String title;
  final String urdu;
  final String arabic;
  final String english;
  final String time;
  final int dayIndex;

  const DuaModel({
    required this.id,
    required this.title,
    required this.urdu,
    required this.arabic,
    required this.english,
    required this.time,
    required this.dayIndex,
  });

  factory DuaModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> doc) {
    final d = doc.data() ?? const {};
    return DuaModel(
      id: doc.id,
      title: (d['title'] as String?) ?? '',
      urdu: (d['urdu'] as String?) ?? '',
      arabic: (d['arabic'] as String?) ?? '',
      english: (d['english'] as String?) ?? '',
      time: (d['time'] as String?) ?? '',
      dayIndex: (d['dayIndex'] as num?)?.toInt() ?? 0,
    );
  }
}