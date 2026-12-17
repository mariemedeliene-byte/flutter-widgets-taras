import 'package:flutter/foundation.dart';

/// Користувач застосунку (незмінна модель).
@immutable
class User {
  const User({required this.id, required this.name, required this.email});

  final String id;
  final String name;
  final String email;

  /// Ініціали для аватара.
  String get initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }

  User copyWith({String? name, String? email}) =>
      User(id: id, name: name ?? this.name, email: email ?? this.email);
}
