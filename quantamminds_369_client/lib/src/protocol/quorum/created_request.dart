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

abstract class CreatedRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CreatedRequest._({
    required this.requestId,
    required this.roomCode,
    required this.requestHash,
    required this.expiresAt,
  });

  factory CreatedRequest({
    required int requestId,
    required String roomCode,
    required String requestHash,
    required DateTime expiresAt,
  }) = _CreatedRequestImpl;

  factory CreatedRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return CreatedRequest(
      requestId: jsonSerialization['requestId'] as int,
      roomCode: jsonSerialization['roomCode'] as String,
      requestHash: jsonSerialization['requestHash'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  int requestId;

  String roomCode;

  String requestHash;

  DateTime expiresAt;

  /// Returns a shallow copy of this [CreatedRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CreatedRequest copyWith({
    int? requestId,
    String? roomCode,
    String? requestHash,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CreatedRequest',
      'requestId': requestId,
      'roomCode': roomCode,
      'requestHash': requestHash,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CreatedRequest',
      'requestId': requestId,
      'roomCode': roomCode,
      'requestHash': requestHash,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CreatedRequestImpl extends CreatedRequest {
  _CreatedRequestImpl({
    required int requestId,
    required String roomCode,
    required String requestHash,
    required DateTime expiresAt,
  }) : super._(
         requestId: requestId,
         roomCode: roomCode,
         requestHash: requestHash,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [CreatedRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CreatedRequest copyWith({
    int? requestId,
    String? roomCode,
    String? requestHash,
    DateTime? expiresAt,
  }) {
    return CreatedRequest(
      requestId: requestId ?? this.requestId,
      roomCode: roomCode ?? this.roomCode,
      requestHash: requestHash ?? this.requestHash,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
