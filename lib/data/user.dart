import 'package:flutter/foundation.dart';

enum UserRole { admin, user }

@immutable
class AppUser {
  final String uid;
  final String? email;
  final String? displayName;
  final UserRole role;
  final List<int> favorisIds; // ids de produits favoris

  const AppUser({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.role,
    this.favorisIds = const [],
  });

  AppUser copyWith({
    String? uid,
    String? email,
    String? displayName,
    UserRole? role,
    List<int>? favorisIds,
  }) {
    return AppUser(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      favorisIds: favorisIds ?? this.favorisIds,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'displayName': displayName,
      'role': role.name,
      'favorisIds': favorisIds,
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      uid: map['uid'] as String,
      email: map['email'] as String?,
      displayName: map['displayName'] as String?,
      role: (map['role'] == 'admin') ? UserRole.admin : UserRole.user,
      favorisIds: (map['favorisIds'] as List<dynamic>?)
              ?.map((e) => e as int)
              .toList() ??
          const [],
    );
  }
}
