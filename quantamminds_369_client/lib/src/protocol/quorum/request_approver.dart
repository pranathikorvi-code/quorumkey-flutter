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

abstract class RequestApprover
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RequestApprover._({
    this.id,
    required this.requestId,
    required this.authUserId,
    required this.displayName,
    this.signature,
    this.signedAt,
    this.motionConfirmedAt,
  });

  factory RequestApprover({
    int? id,
    required int requestId,
    required _isc.UuidValue authUserId,
    required String displayName,
    String? signature,
    DateTime? signedAt,
    DateTime? motionConfirmedAt,
  }) = _RequestApproverImpl;

  factory RequestApprover.fromJson(Map<String, dynamic> jsonSerialization) {
    return RequestApprover(
      id: jsonSerialization['id'] as int?,
      requestId: jsonSerialization['requestId'] as int,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      displayName: jsonSerialization['displayName'] as String,
      signature: jsonSerialization['signature'] as String?,
      signedAt: jsonSerialization['signedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['signedAt']),
      motionConfirmedAt: jsonSerialization['motionConfirmedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['motionConfirmedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int requestId;

  _isc.UuidValue authUserId;

  String displayName;

  String? signature;

  DateTime? signedAt;

  DateTime? motionConfirmedAt;

  /// Returns a shallow copy of this [RequestApprover]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RequestApprover copyWith({
    int? id,
    int? requestId,
    _isc.UuidValue? authUserId,
    String? displayName,
    String? signature,
    DateTime? signedAt = const _isc.$UndefinedDateTime(),
    DateTime? motionConfirmedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RequestApprover',
      if (id != null) 'id': id,
      'requestId': requestId,
      'authUserId': authUserId.toJson(),
      'displayName': displayName,
      if (signature != null) 'signature': signature,
      if (signedAt != null) 'signedAt': signedAt?.toJson(),
      if (motionConfirmedAt != null)
        'motionConfirmedAt': motionConfirmedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RequestApprover',
      if (id != null) 'id': id,
      'requestId': requestId,
      'authUserId': authUserId.toJson(),
      'displayName': displayName,
      if (signature != null) 'signature': signature,
      if (signedAt != null) 'signedAt': signedAt?.toJson(),
      if (motionConfirmedAt != null)
        'motionConfirmedAt': motionConfirmedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RequestApproverImpl extends RequestApprover {
  _RequestApproverImpl({
    int? id,
    required int requestId,
    required _isc.UuidValue authUserId,
    required String displayName,
    String? signature,
    DateTime? signedAt,
    DateTime? motionConfirmedAt,
  }) : super._(
         id: id,
         requestId: requestId,
         authUserId: authUserId,
         displayName: displayName,
         signature: signature,
         signedAt: signedAt,
         motionConfirmedAt: motionConfirmedAt,
       );

  /// Returns a shallow copy of this [RequestApprover]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RequestApprover copyWith({
    Object? id = _Undefined,
    int? requestId,
    _isc.UuidValue? authUserId,
    String? displayName,
    Object? signature = _Undefined,
    DateTime? signedAt = const _isc.$UndefinedDateTime(),
    DateTime? motionConfirmedAt = const _isc.$UndefinedDateTime(),
  }) {
    return RequestApprover(
      id: id is int? ? id : this.id,
      requestId: requestId ?? this.requestId,
      authUserId: authUserId ?? this.authUserId,
      displayName: displayName ?? this.displayName,
      signature: signature is String? ? signature : this.signature,
      signedAt: signedAt is _isc.UndefinedSentinel ? this.signedAt : signedAt,
      motionConfirmedAt: motionConfirmedAt is _isc.UndefinedSentinel
          ? this.motionConfirmedAt
          : motionConfirmedAt,
    );
  }
}
