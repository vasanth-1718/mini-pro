// lib/datastorer/add_att.dart
import 'dart:convert';

/// Model
class Addatt {
  final String uid;
  final String name;
  final int attendedClasses;
  final String timestamp;

  Addatt({
    required this.uid,
    required this.name,
    required this.attendedClasses,
    required this.timestamp,
  });

  factory Addatt.fromJson(Map<String, dynamic> json) => Addatt(
        uid: json['UID'] as String,
        name: json['name'] as String,
        attendedClasses: json['attendedClasses'] as int,
        timestamp:
            json['timestamp'] as String? ?? DateTime.now().toIso8601String(),
      );

  Map<String, dynamic> toJson() => {
        'UID': uid,
        'name': name,
        'attendedClasses': attendedClasses,
        'timestamp': timestamp,
      };

  @override
  String toString() => jsonEncode(toJson());
}

/// Simple in‑memory list. Swap for Hive/Isar/SQLite later.
class AddAttStore {
  static final List<Addatt> _items = [];

  static void push(Addatt item) => _items.add(item);

  static List<Addatt> get all => List.unmodifiable(_items);
}
