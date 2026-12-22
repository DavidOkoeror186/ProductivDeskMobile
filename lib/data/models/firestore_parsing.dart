import 'package:cloud_firestore/cloud_firestore.dart';

/// Null-safe readers for Firestore maps. Documents written by older builds,
/// or with a pending server timestamp, must never crash a list.
DateTime? readDate(Object? value) {
  if (value is Timestamp) return value.toDate();
  if (value is DateTime) return value;
  if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
  if (value is String) return DateTime.tryParse(value);
  return null;
}

String readString(Object? value, [String fallback = '']) =>
    value is String ? value : fallback;

bool readBool(Object? value, [bool fallback = false]) =>
    value is bool ? value : fallback;

List<String> readStringList(Object? value) =>
    value is List ? value.whereType<String>().toList() : const [];

int readInt(Object? value, [int fallback = 0]) =>
    value is num ? value.toInt() : fallback;
