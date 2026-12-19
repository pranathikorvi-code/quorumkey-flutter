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

abstract class AuditEntryView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuditEntryView._({
    required this.id,
    this.requestId,
    required this.actorName,
    required this.action,
    this.details,
    required this.hash,
    required this.prevHash,
    required this.createdAt,
  });

  factory AuditEntryView({
    required int id,
    int? requestId,
    required String actorName,
    required String action,
    String? details,
    required String hash,
    required String prevHash,
    required DateTime createdAt,
  }) = _AuditEntryViewImpl;

  factory AuditEntryView.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuditEntryView(
      id: jsonSerialization['id'] as int,
      requestId: jsonSerialization['requestId'] as int?,
      actorName: jsonSerialization['actorName'] as String,
      action: jsonSerialization['action'] as String,
      details: jsonSerialization['details'] as String?,
      hash: jsonSerialization['hash'] as String,
      prevHash: jsonSerialization['prevHash'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int id;

  int? requestId;

  String actorName;

  String action;

  String? details;

  String hash;

  String prevHash;

  DateTime createdAt;

  /// Returns a shallow copy of this [AuditEntryView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuditEntryView copyWith({
    int? id,
    int? requestId,
    String? actorName,
    String? action,
    String? details,
    String? hash,
    String? prevHash,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuditEntryView',
      'id': id,
      if (requestId != null) 'requestId': requestId,
      'actorName': actorName,
      'action': action,
      if (details != null) 'details': details,
      'hash': hash,
      'prevHash': prevHash,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuditEntryView',
      'id': id,
      if (requestId != null) 'requestId': requestId,
      'actorName': actorName,
      'action': action,
      if (details != null) 'details': details,
      'hash': hash,
      'prevHash': prevHash,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuditEntryViewImpl extends AuditEntryView {
  _AuditEntryViewImpl({
    required int id,
    int? requestId,
    required String actorName,
    required String action,
    String? details,
    required String hash,
    required String prevHash,
    required DateTime createdAt,
  }) : super._(
         id: id,
         requestId: requestId,
         actorName: actorName,
         action: action,
         details: details,
         hash: hash,
         prevHash: prevHash,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AuditEntryView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuditEntryView copyWith({
    int? id,
    Object? requestId = _Undefined,
    String? actorName,
    String? action,
    Object? details = _Undefined,
    String? hash,
    String? prevHash,
    DateTime? createdAt,
  }) {
    return AuditEntryView(
      id: id ?? this.id,
      requestId: requestId is int? ? requestId : this.requestId,
      actorName: actorName ?? this.actorName,
      action: action ?? this.action,
      details: details is String? ? details : this.details,
      hash: hash ?? this.hash,
      prevHash: prevHash ?? this.prevHash,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
