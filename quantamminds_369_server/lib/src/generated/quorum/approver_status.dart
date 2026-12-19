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
import 'package:serverpod/serverpod.dart' as _is;

abstract class ApproverStatus
    implements _is.SerializableModel, _is.ProtocolSerialization {
  ApproverStatus._({
    required this.authUserId,
    required this.displayName,
    required this.signed,
    this.signedAt,
    required this.motionConfirmed,
    required this.isCurrentUser,
  });

  factory ApproverStatus({
    required _is.UuidValue authUserId,
    required String displayName,
    required bool signed,
    DateTime? signedAt,
    required bool motionConfirmed,
    required bool isCurrentUser,
  }) = _ApproverStatusImpl;

  factory ApproverStatus.fromJson(Map<String, dynamic> jsonSerialization) {
    return ApproverStatus(
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      displayName: jsonSerialization['displayName'] as String,
      signed: _is.BoolJsonExtension.fromJson(jsonSerialization['signed']),
      signedAt: jsonSerialization['signedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['signedAt']),
      motionConfirmed: _is.BoolJsonExtension.fromJson(
        jsonSerialization['motionConfirmed'],
      ),
      isCurrentUser: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isCurrentUser'],
      ),
    );
  }

  _is.UuidValue authUserId;

  String displayName;

  bool signed;

  DateTime? signedAt;

  bool motionConfirmed;

  bool isCurrentUser;

  /// Returns a shallow copy of this [ApproverStatus]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ApproverStatus copyWith({
    _is.UuidValue? authUserId,
    String? displayName,
    bool? signed,
    DateTime? signedAt = const _is.$UndefinedDateTime(),
    bool? motionConfirmed,
    bool? isCurrentUser,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ApproverStatus',
      'authUserId': authUserId.toJson(),
      'displayName': displayName,
      'signed': signed,
      if (signedAt != null) 'signedAt': signedAt?.toJson(),
      'motionConfirmed': motionConfirmed,
      'isCurrentUser': isCurrentUser,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ApproverStatus',
      'authUserId': authUserId.toJson(),
      'displayName': displayName,
      'signed': signed,
      if (signedAt != null) 'signedAt': signedAt?.toJson(),
      'motionConfirmed': motionConfirmed,
      'isCurrentUser': isCurrentUser,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _ApproverStatusImpl extends ApproverStatus {
  _ApproverStatusImpl({
    required _is.UuidValue authUserId,
    required String displayName,
    required bool signed,
    DateTime? signedAt,
    required bool motionConfirmed,
    required bool isCurrentUser,
  }) : super._(
         authUserId: authUserId,
         displayName: displayName,
         signed: signed,
         signedAt: signedAt,
         motionConfirmed: motionConfirmed,
         isCurrentUser: isCurrentUser,
       );

  /// Returns a shallow copy of this [ApproverStatus]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ApproverStatus copyWith({
    _is.UuidValue? authUserId,
    String? displayName,
    bool? signed,
    DateTime? signedAt = const _is.$UndefinedDateTime(),
    bool? motionConfirmed,
    bool? isCurrentUser,
  }) {
    return ApproverStatus(
      authUserId: authUserId ?? this.authUserId,
      displayName: displayName ?? this.displayName,
      signed: signed ?? this.signed,
      signedAt: signedAt is _is.UndefinedSentinel ? this.signedAt : signedAt,
      motionConfirmed: motionConfirmed ?? this.motionConfirmed,
      isCurrentUser: isCurrentUser ?? this.isCurrentUser,
    );
  }
}
