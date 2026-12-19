/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../quorum/user_role.dart' as _iefjjvpi;

abstract class AppUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppUser._({
    this.id,
    required this.authUserId,
    required this.email,
    required this.displayName,
    required this.role,
    bool? isArchived,
    DateTime? createdAt,
  }) : isArchived = isArchived ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory AppUser({
    int? id,
    required _isc.UuidValue authUserId,
    required String email,
    required String displayName,
    required _iefjjvpi.UserRole role,
    bool? isArchived,
    DateTime? createdAt,
  }) = _AppUserImpl;

  factory AppUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppUser(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      email: jsonSerialization['email'] as String,
      displayName: jsonSerialization['displayName'] as String,
      role: _iefjjvpi.UserRole.fromJson((jsonSerialization['role'] as String)),
      isArchived: jsonSerialization['isArchived'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isArchived']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  String email;

  String displayName;

  _iefjjvpi.UserRole role;

  bool isArchived;

  DateTime createdAt;

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppUser copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    String? email,
    String? displayName,
    _iefjjvpi.UserRole? role,
    bool? isArchived,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'email': email,
      'displayName': displayName,
      'role': role.toJson(),
      'isArchived': isArchived,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'email': email,
      'displayName': displayName,
      'role': role.toJson(),
      'isArchived': isArchived,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppUserImpl extends AppUser {
  _AppUserImpl({
    int? id,
    required _isc.UuidValue authUserId,
    required String email,
    required String displayName,
    required _iefjjvpi.UserRole role,
    bool? isArchived,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         email: email,
         displayName: displayName,
         role: role,
         isArchived: isArchived,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppUser copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    String? email,
    String? displayName,
    _iefjjvpi.UserRole? role,
    bool? isArchived,
    DateTime? createdAt,
  }) {
    return AppUser(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      isArchived: isArchived ?? this.isArchived,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
