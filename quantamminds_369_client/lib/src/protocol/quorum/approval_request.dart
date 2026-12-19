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

abstract class ApprovalRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ApprovalRequest._({
    this.id,
    required this.title,
    required this.description,
    String? changesSummary,
    String? productName,
    _id2tocqu.BankGroup? bankGroup,
    required this.targetEnvironment,
    required this.requestedByAuthUserId,
    required this.requestedByName,
    required this.roomCode,
    _io2htw7j.ApprovalStatus? status,
    required this.requestHash,
    required this.expiresAt,
    this.motionNonce,
    this.motionDeadline,
    this.evidencePath,
    this.evidenceName,
    DateTime? createdAt,
  }) : changesSummary = changesSummary ?? '',
       productName = productName ?? '',
       bankGroup = bankGroup ?? _id2tocqu.BankGroup.coreBanking,
       status = status ?? _io2htw7j.ApprovalStatus.pending,
       createdAt = createdAt ?? DateTime.now();

  factory ApprovalRequest({
    int? id,
    required String title,
    required String description,
    String? changesSummary,
    String? productName,
    _id2tocqu.BankGroup? bankGroup,
    required String targetEnvironment,
    required _isc.UuidValue requestedByAuthUserId,
    required String requestedByName,
    required String roomCode,
    _io2htw7j.ApprovalStatus? status,
    required String requestHash,
    required DateTime expiresAt,
    String? motionNonce,
    DateTime? motionDeadline,
    String? evidencePath,
    String? evidenceName,
    DateTime? createdAt,
  }) = _ApprovalRequestImpl;

  factory ApprovalRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return ApprovalRequest(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      changesSummary: jsonSerialization['changesSummary'] as String?,
      productName: jsonSerialization['productName'] as String?,
      bankGroup: jsonSerialization['bankGroup'] == null
          ? null
          : _id2tocqu.BankGroup.fromJson(
              (jsonSerialization['bankGroup'] as String),
            ),
      targetEnvironment: jsonSerialization['targetEnvironment'] as String,
      requestedByAuthUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['requestedByAuthUserId'],
      ),
      requestedByName: jsonSerialization['requestedByName'] as String,
      roomCode: jsonSerialization['roomCode'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _io2htw7j.ApprovalStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      requestHash: jsonSerialization['requestHash'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      motionNonce: jsonSerialization['motionNonce'] as String?,
      motionDeadline: jsonSerialization['motionDeadline'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['motionDeadline'],
            ),
      evidencePath: jsonSerialization['evidencePath'] as String?,
      evidenceName: jsonSerialization['evidenceName'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String description;

  String changesSummary;

  String productName;

  _id2tocqu.BankGroup bankGroup;

  String targetEnvironment;

  _isc.UuidValue requestedByAuthUserId;

  String requestedByName;

  String roomCode;

  _io2htw7j.ApprovalStatus status;

  String requestHash;

  DateTime expiresAt;

  String? motionNonce;

  DateTime? motionDeadline;

  String? evidencePath;

  String? evidenceName;

  DateTime createdAt;

  /// Returns a shallow copy of this [ApprovalRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ApprovalRequest copyWith({
    int? id,
    String? title,
    String? description,
    String? changesSummary,
    String? productName,
    _id2tocqu.BankGroup? bankGroup,
    String? targetEnvironment,
    _isc.UuidValue? requestedByAuthUserId,
    String? requestedByName,
    String? roomCode,
    _io2htw7j.ApprovalStatus? status,
    String? requestHash,
    DateTime? expiresAt,
    String? motionNonce,
    DateTime? motionDeadline = const _isc.$UndefinedDateTime(),
    String? evidencePath,
    String? evidenceName,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ApprovalRequest',
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'changesSummary': changesSummary,
      'productName': productName,
      'bankGroup': bankGroup.toJson(),
      'targetEnvironment': targetEnvironment,
      'requestedByAuthUserId': requestedByAuthUserId.toJson(),
      'requestedByName': requestedByName,
      'roomCode': roomCode,
      'status': status.toJson(),
      'requestHash': requestHash,
      'expiresAt': expiresAt.toJson(),
      if (motionNonce != null) 'motionNonce': motionNonce,
      if (motionDeadline != null) 'motionDeadline': motionDeadline?.toJson(),
      if (evidencePath != null) 'evidencePath': evidencePath,
      if (evidenceName != null) 'evidenceName': evidenceName,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ApprovalRequest',
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'changesSummary': changesSummary,
      'productName': productName,
      'bankGroup': bankGroup.toJson(),
      'targetEnvironment': targetEnvironment,
      'requestedByAuthUserId': requestedByAuthUserId.toJson(),
      'requestedByName': requestedByName,
      'roomCode': roomCode,
      'status': status.toJson(),
      'requestHash': requestHash,
      'expiresAt': expiresAt.toJson(),
      if (motionNonce != null) 'motionNonce': motionNonce,
      if (motionDeadline != null) 'motionDeadline': motionDeadline?.toJson(),
      if (evidencePath != null) 'evidencePath': evidencePath,
      if (evidenceName != null) 'evidenceName': evidenceName,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ApprovalRequestImpl extends ApprovalRequest {
  _ApprovalRequestImpl({
    int? id,
    required String title,
    required String description,
    String? changesSummary,
    String? productName,
    _id2tocqu.BankGroup? bankGroup,
    required String targetEnvironment,
    required _isc.UuidValue requestedByAuthUserId,
    required String requestedByName,
    required String roomCode,
    _io2htw7j.ApprovalStatus? status,
    required String requestHash,
    required DateTime expiresAt,
    String? motionNonce,
    DateTime? motionDeadline,
    String? evidencePath,
    String? evidenceName,
    DateTime? createdAt,
  }) : super._(
         id: id,
         title: title,
         description: description,
         changesSummary: changesSummary,
         productName: productName,
         bankGroup: bankGroup,
         targetEnvironment: targetEnvironment,
         requestedByAuthUserId: requestedByAuthUserId,
         requestedByName: requestedByName,
         roomCode: roomCode,
         status: status,
         requestHash: requestHash,
         expiresAt: expiresAt,
         motionNonce: motionNonce,
         motionDeadline: motionDeadline,
         evidencePath: evidencePath,
         evidenceName: evidenceName,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ApprovalRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ApprovalRequest copyWith({
    Object? id = _Undefined,
    String? title,
    String? description,
    String? changesSummary,
    String? productName,
    _id2tocqu.BankGroup? bankGroup,
    String? targetEnvironment,
    _isc.UuidValue? requestedByAuthUserId,
    String? requestedByName,
    String? roomCode,
    _io2htw7j.ApprovalStatus? status,
    String? requestHash,
    DateTime? expiresAt,
    Object? motionNonce = _Undefined,
    DateTime? motionDeadline = const _isc.$UndefinedDateTime(),
    Object? evidencePath = _Undefined,
    Object? evidenceName = _Undefined,
    DateTime? createdAt,
  }) {
    return ApprovalRequest(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      changesSummary: changesSummary ?? this.changesSummary,
      productName: productName ?? this.productName,
      bankGroup: bankGroup ?? this.bankGroup,
      targetEnvironment: targetEnvironment ?? this.targetEnvironment,
      requestedByAuthUserId:
          requestedByAuthUserId ?? this.requestedByAuthUserId,
      requestedByName: requestedByName ?? this.requestedByName,
      roomCode: roomCode ?? this.roomCode,
      status: status ?? this.status,
      requestHash: requestHash ?? this.requestHash,
      expiresAt: expiresAt ?? this.expiresAt,
      motionNonce: motionNonce is String? ? motionNonce : this.motionNonce,
      motionDeadline: motionDeadline is _isc.UndefinedSentinel
          ? this.motionDeadline
          : motionDeadline,
      evidencePath: evidencePath is String? ? evidencePath : this.evidencePath,
      evidenceName: evidenceName is String? ? evidenceName : this.evidenceName,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
