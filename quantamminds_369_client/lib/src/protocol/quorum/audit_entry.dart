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

abstract class AuditEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuditEntry._({
    this.id,
    this.requestId,
    this.authUserId,
    required this.action,
    this.details,
    required this.prevHash,
    required this.hash,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory AuditEntry({
    int? id,
    int? requestId,
    _isc.UuidValue? authUserId,
    required String action,
    String? details,
    required String prevHash,
    required String hash,
    DateTime? createdAt,
  }) = _AuditEntryImpl;

  factory AuditEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuditEntry(
      id: jsonSerialization['id'] as int?,
      requestId: jsonSerialization['requestId'] as int?,
      authUserId: jsonSerialization['authUserId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['authUserId'],
            ),
      action: jsonSerialization['action'] as String,
      details: jsonSerialization['details'] as String?,
      prevHash: jsonSerialization['prevHash'] as String,
      hash: jsonSerialization['hash'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? requestId;

  _isc.UuidValue? authUserId;

  String action;

  String? details;

  String prevHash;

  String hash;

  DateTime createdAt;

  /// Returns a shallow copy of this [AuditEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuditEntry copyWith({
    int? id,
    int? requestId,
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    String? action,
    String? details,
    String? prevHash,
    String? hash,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuditEntry',
      if (id != null) 'id': id,
      if (requestId != null) 'requestId': requestId,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'action': action,
      if (details != null) 'details': details,
      'prevHash': prevHash,
      'hash': hash,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuditEntry',
      if (id != null) 'id': id,
      if (requestId != null) 'requestId': requestId,
      if (authUserId != null) 'authUserId': authUserId?.toJson(),
      'action': action,
      if (details != null) 'details': details,
      'prevHash': prevHash,
      'hash': hash,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuditEntryImpl extends AuditEntry {
  _AuditEntryImpl({
    int? id,
    int? requestId,
    _isc.UuidValue? authUserId,
    required String action,
    String? details,
    required String prevHash,
    required String hash,
    DateTime? createdAt,
  }) : super._(
         id: id,
         requestId: requestId,
         authUserId: authUserId,
         action: action,
         details: details,
         prevHash: prevHash,
         hash: hash,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AuditEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuditEntry copyWith({
    Object? id = _Undefined,
    Object? requestId = _Undefined,
    _isc.UuidValue? authUserId = const _isc.$UndefinedUuidValue(),
    String? action,
    Object? details = _Undefined,
    String? prevHash,
    String? hash,
    DateTime? createdAt,
  }) {
    return AuditEntry(
      id: id is int? ? id : this.id,
      requestId: requestId is int? ? requestId : this.requestId,
      authUserId: authUserId is _isc.UndefinedSentinel
          ? this.authUserId
          : authUserId,
      action: action ?? this.action,
      details: details is String? ? details : this.details,
      prevHash: prevHash ?? this.prevHash,
      hash: hash ?? this.hash,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
