// models/user_model.dart
// Representa o usuário autenticado, espelhando o documento no Firestore.

import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final String name;
  final bool isPremium;
  final DateTime createdAt;

  const UserModel({
    required this.uid,
    required this.email,
    required this.name,
    required this.isPremium,
    required this.createdAt,
  });

  // ── Firestore → Model ────────────────────────────────────────────────────
  factory UserModel.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> snap) {
    final d = snap.data()!;
    return UserModel(
      uid: snap.id,
      email: d['email'] as String,
      name: d['name'] as String,
      isPremium: d['isPremium'] as bool? ?? false,
      createdAt: (d['createdAt'] as Timestamp).toDate(),
    );
  }

  // ── Model → Firestore ────────────────────────────────────────────────────
  Map<String, dynamic> toFirestore() => {
        'email': email,
        'name': name,
        'isPremium': isPremium,
        'createdAt': Timestamp.fromDate(createdAt),
      };

  UserModel copyWith({bool? isPremium, String? name}) => UserModel(
        uid: uid,
        email: email,
        name: name ?? this.name,
        isPremium: isPremium ?? this.isPremium,
        createdAt: createdAt,
      );
}
