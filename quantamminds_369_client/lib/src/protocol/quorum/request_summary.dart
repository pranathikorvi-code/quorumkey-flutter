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
import '../quorum/approval_status.dart' as _io2htw7j;
import '../quorum/bank_group.dart' as _id2tocqu;

abstract class RequestSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RequestSummary._({
    required this.requestId,
    required this.title,
    required this.productName,
    required this.bankGroup,
    required this.roomCode,
    required this.status,
    required this.expiresAt,
    required this.requestedByName,
    required this.quorumRequired,
    required this.signedCount,
  });

  factory RequestSummary({
    required int requestId,
    required String title,
    required String productName,
    required _id2tocqu.BankGroup bankGroup,
    required String roomCode,
    required _io2htw7j.ApprovalStatus status,
    required DateTime expiresAt,
    required String requestedByName,
    required int quorumRequired,
    required int signedCount,
  }) = _RequestSummaryImpl;

  factory RequestSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return RequestSummary(
      requestId: jsonSerialization['requestId'] as int,
      title: jsonSerialization['title'] as String,
      productName: jsonSerialization['productName'] as String,
      bankGroup: _id2tocqu.BankGroup.fromJson(
        (jsonSerialization['bankGroup'] as String),
      ),
      roomCode: jsonSerialization['roomCode'] as String,
      status: _io2htw7j.ApprovalStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      requestedByName: jsonSerialization['requestedByName'] as String,
      quorumRequired: jsonSerialization['quorumRequired'] as int,
      signedCount: jsonSerialization['signedCount'] as int,
    );
  }

  int requestId;

  String title;

  String productName;

  _id2tocqu.BankGroup bankGroup;

  String roomCode;

  _io2htw7j.ApprovalStatus status;

  DateTime expiresAt;

  String requestedByName;

  int quorumRequired;

  int signedCount;

  /// Returns a shallow copy of this [RequestSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RequestSummary copyWith({
    int? requestId,
    String? title,
    String? productName,
    _id2tocqu.BankGroup? bankGroup,
    String? roomCode,
    _io2htw7j.ApprovalStatus? status,
    DateTime? expiresAt,
    String? requestedByName,
    int? quorumRequired,
    int? signedCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RequestSummary',
      'requestId': requestId,
      'title': title,
      'productName': productName,
      'bankGroup': bankGroup.toJson(),
      'roomCode': roomCode,
      'status': status.toJson(),
      'expiresAt': expiresAt.toJson(),
      'requestedByName': requestedByName,
      'quorumRequired': quorumRequired,
      'signedCount': signedCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RequestSummary',
      'requestId': requestId,
      'title': title,
      'productName': productName,
      'bankGroup': bankGroup.toJson(),
      'roomCode': roomCode,
      'status': status.toJson(),
      'expiresAt': expiresAt.toJson(),
      'requestedByName': requestedByName,
      'quorumRequired': quorumRequired,
      'signedCount': signedCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RequestSummaryImpl extends RequestSummary {
  _RequestSummaryImpl({
    required int requestId,
    required String title,
    required String productName,
    required _id2tocqu.BankGroup bankGroup,
    required String roomCode,
    required _io2htw7j.ApprovalStatus status,
    required DateTime expiresAt,
    required String requestedByName,
    required int quorumRequired,
    required int signedCount,
  }) : super._(
         requestId: requestId,
         title: title,
         productName: productName,
         bankGroup: bankGroup,
         roomCode: roomCode,
         status: status,
         expiresAt: expiresAt,
         requestedByName: requestedByName,
         quorumRequired: quorumRequired,
         signedCount: signedCount,
       );

  /// Returns a shallow copy of this [RequestSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RequestSummary copyWith({
    int? requestId,
    String? title,
    String? productName,
    _id2tocqu.BankGroup? bankGroup,
    String? roomCode,
    _io2htw7j.ApprovalStatus? status,
    DateTime? expiresAt,
    String? requestedByName,
    int? quorumRequired,
    int? signedCount,
  }) {
    return RequestSummary(
      requestId: requestId ?? this.requestId,
      title: title ?? this.title,
      productName: productName ?? this.productName,
      bankGroup: bankGroup ?? this.bankGroup,
      roomCode: roomCode ?? this.roomCode,
      status: status ?? this.status,
      expiresAt: expiresAt ?? this.expiresAt,
      requestedByName: requestedByName ?? this.requestedByName,
      quorumRequired: quorumRequired ?? this.quorumRequired,
      signedCount: signedCount ?? this.signedCount,
    );
  }
}
