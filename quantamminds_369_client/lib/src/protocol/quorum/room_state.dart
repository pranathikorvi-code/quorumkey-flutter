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
import 'package:quantamminds_369_client/src/protocol/protocol.dart'
    as _icvf5xpj;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../quorum/approval_status.dart' as _io2htw7j;
import '../quorum/approver_status.dart' as _ilbkj8bw;
import '../quorum/bank_group.dart' as _id2tocqu;
import '../quorum/user_role.dart' as _iefjjvpi;

abstract class RoomState
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomState._({
    required this.requestId,
    required this.title,
    required this.description,
    required this.changesSummary,
    required this.productName,
    required this.bankGroup,
    required this.targetEnvironment,
    required this.status,
    required this.roomCode,
    required this.requestHash,
    required this.expiresAt,
    required this.requestedByName,
    required this.quorumRequired,
    required this.signedCount,
    this.currentUserRole,
    this.currentUserName,
    required this.canSign,
    this.motionNonce,
    this.motionDeadline,
    required this.canSubmitMotion,
    this.evidenceName,
    this.accessCode,
    this.accessCodeExpiresAt,
    required this.approvers,
  });

  factory RoomState({
    required int requestId,
    required String title,
    required String description,
    required String changesSummary,
    required String productName,
    required _id2tocqu.BankGroup bankGroup,
    required String targetEnvironment,
    required _io2htw7j.ApprovalStatus status,
    required String roomCode,
    required String requestHash,
    required DateTime expiresAt,
    required String requestedByName,
    required int quorumRequired,
    required int signedCount,
    _iefjjvpi.UserRole? currentUserRole,
    String? currentUserName,
    required bool canSign,
    String? motionNonce,
    DateTime? motionDeadline,
    required bool canSubmitMotion,
    String? evidenceName,
    String? accessCode,
    DateTime? accessCodeExpiresAt,
    required List<_ilbkj8bw.ApproverStatus> approvers,
  }) = _RoomStateImpl;

  factory RoomState.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomState(
      requestId: jsonSerialization['requestId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      changesSummary: jsonSerialization['changesSummary'] as String,
      productName: jsonSerialization['productName'] as String,
      bankGroup: _id2tocqu.BankGroup.fromJson(
        (jsonSerialization['bankGroup'] as String),
      ),
      targetEnvironment: jsonSerialization['targetEnvironment'] as String,
      status: _io2htw7j.ApprovalStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      roomCode: jsonSerialization['roomCode'] as String,
      requestHash: jsonSerialization['requestHash'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      requestedByName: jsonSerialization['requestedByName'] as String,
      quorumRequired: jsonSerialization['quorumRequired'] as int,
      signedCount: jsonSerialization['signedCount'] as int,
      currentUserRole: jsonSerialization['currentUserRole'] == null
          ? null
          : _iefjjvpi.UserRole.fromJson(
              (jsonSerialization['currentUserRole'] as String),
            ),
      currentUserName: jsonSerialization['currentUserName'] as String?,
      canSign: _isc.BoolJsonExtension.fromJson(jsonSerialization['canSign']),
      motionNonce: jsonSerialization['motionNonce'] as String?,
      motionDeadline: jsonSerialization['motionDeadline'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['motionDeadline'],
            ),
      canSubmitMotion: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['canSubmitMotion'],
      ),
      evidenceName: jsonSerialization['evidenceName'] as String?,
      accessCode: jsonSerialization['accessCode'] as String?,
      accessCodeExpiresAt: jsonSerialization['accessCodeExpiresAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['accessCodeExpiresAt'],
            ),
      approvers: _icvf5xpj.Protocol()
          .deserialize<List<_ilbkj8bw.ApproverStatus>>(
            jsonSerialization['approvers'],
          ),
    );
  }

  int requestId;

  String title;

  String description;

  String changesSummary;

  String productName;

  _id2tocqu.BankGroup bankGroup;

  String targetEnvironment;

  _io2htw7j.ApprovalStatus status;

  String roomCode;

  String requestHash;

  DateTime expiresAt;

  String requestedByName;

  int quorumRequired;

  int signedCount;

  _iefjjvpi.UserRole? currentUserRole;

  String? currentUserName;

  bool canSign;

  String? motionNonce;

  DateTime? motionDeadline;

  bool canSubmitMotion;

  String? evidenceName;

  String? accessCode;

  DateTime? accessCodeExpiresAt;

  List<_ilbkj8bw.ApproverStatus> approvers;

  /// Returns a shallow copy of this [RoomState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomState copyWith({
    int? requestId,
    String? title,
    String? description,
    String? changesSummary,
    String? productName,
    _id2tocqu.BankGroup? bankGroup,
    String? targetEnvironment,
    _io2htw7j.ApprovalStatus? status,
    String? roomCode,
    String? requestHash,
    DateTime? expiresAt,
    String? requestedByName,
    int? quorumRequired,
    int? signedCount,
    _iefjjvpi.UserRole? currentUserRole,
    String? currentUserName,
    bool? canSign,
    String? motionNonce,
    DateTime? motionDeadline = const _isc.$UndefinedDateTime(),
    bool? canSubmitMotion,
    String? evidenceName,
    String? accessCode,
    DateTime? accessCodeExpiresAt = const _isc.$UndefinedDateTime(),
    List<_ilbkj8bw.ApproverStatus>? approvers,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomState',
      'requestId': requestId,
      'title': title,
      'description': description,
      'changesSummary': changesSummary,
      'productName': productName,
      'bankGroup': bankGroup.toJson(),
      'targetEnvironment': targetEnvironment,
      'status': status.toJson(),
      'roomCode': roomCode,
      'requestHash': requestHash,
      'expiresAt': expiresAt.toJson(),
      'requestedByName': requestedByName,
      'quorumRequired': quorumRequired,
      'signedCount': signedCount,
      if (currentUserRole != null) 'currentUserRole': currentUserRole?.toJson(),
      if (currentUserName != null) 'currentUserName': currentUserName,
      'canSign': canSign,
      if (motionNonce != null) 'motionNonce': motionNonce,
      if (motionDeadline != null) 'motionDeadline': motionDeadline?.toJson(),
      'canSubmitMotion': canSubmitMotion,
      if (evidenceName != null) 'evidenceName': evidenceName,
      if (accessCode != null) 'accessCode': accessCode,
      if (accessCodeExpiresAt != null)
        'accessCodeExpiresAt': accessCodeExpiresAt?.toJson(),
      'approvers': approvers.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomState',
      'requestId': requestId,
      'title': title,
      'description': description,
      'changesSummary': changesSummary,
      'productName': productName,
      'bankGroup': bankGroup.toJson(),
      'targetEnvironment': targetEnvironment,
      'status': status.toJson(),
      'roomCode': roomCode,
      'requestHash': requestHash,
      'expiresAt': expiresAt.toJson(),
      'requestedByName': requestedByName,
      'quorumRequired': quorumRequired,
      'signedCount': signedCount,
      if (currentUserRole != null) 'currentUserRole': currentUserRole?.toJson(),
      if (currentUserName != null) 'currentUserName': currentUserName,
      'canSign': canSign,
      if (motionNonce != null) 'motionNonce': motionNonce,
      if (motionDeadline != null) 'motionDeadline': motionDeadline?.toJson(),
      'canSubmitMotion': canSubmitMotion,
      if (evidenceName != null) 'evidenceName': evidenceName,
      if (accessCode != null) 'accessCode': accessCode,
      if (accessCodeExpiresAt != null)
        'accessCodeExpiresAt': accessCodeExpiresAt?.toJson(),
      'approvers': approvers.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomStateImpl extends RoomState {
  _RoomStateImpl({
    required int requestId,
    required String title,
    required String description,
    required String changesSummary,
    required String productName,
    required _id2tocqu.BankGroup bankGroup,
    required String targetEnvironment,
    required _io2htw7j.ApprovalStatus status,
    required String roomCode,
    required String requestHash,
    required DateTime expiresAt,
    required String requestedByName,
    required int quorumRequired,
    required int signedCount,
    _iefjjvpi.UserRole? currentUserRole,
    String? currentUserName,
    required bool canSign,
    String? motionNonce,
    DateTime? motionDeadline,
    required bool canSubmitMotion,
    String? evidenceName,
    String? accessCode,
    DateTime? accessCodeExpiresAt,
    required List<_ilbkj8bw.ApproverStatus> approvers,
  }) : super._(
         requestId: requestId,
         title: title,
         description: description,
         changesSummary: changesSummary,
         productName: productName,
         bankGroup: bankGroup,
         targetEnvironment: targetEnvironment,
         status: status,
         roomCode: roomCode,
         requestHash: requestHash,
         expiresAt: expiresAt,
         requestedByName: requestedByName,
         quorumRequired: quorumRequired,
         signedCount: signedCount,
         currentUserRole: currentUserRole,
         currentUserName: currentUserName,
         canSign: canSign,
         motionNonce: motionNonce,
         motionDeadline: motionDeadline,
         canSubmitMotion: canSubmitMotion,
         evidenceName: evidenceName,
         accessCode: accessCode,
         accessCodeExpiresAt: accessCodeExpiresAt,
         approvers: approvers,
       );

  /// Returns a shallow copy of this [RoomState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomState copyWith({
    int? requestId,
    String? title,
    String? description,
    String? changesSummary,
    String? productName,
    _id2tocqu.BankGroup? bankGroup,
    String? targetEnvironment,
    _io2htw7j.ApprovalStatus? status,
    String? roomCode,
    String? requestHash,
    DateTime? expiresAt,
    String? requestedByName,
    int? quorumRequired,
    int? signedCount,
    Object? currentUserRole = _Undefined,
    Object? currentUserName = _Undefined,
    bool? canSign,
    Object? motionNonce = _Undefined,
    DateTime? motionDeadline = const _isc.$UndefinedDateTime(),
    bool? canSubmitMotion,
    Object? evidenceName = _Undefined,
    Object? accessCode = _Undefined,
    DateTime? accessCodeExpiresAt = const _isc.$UndefinedDateTime(),
    List<_ilbkj8bw.ApproverStatus>? approvers,
  }) {
    return RoomState(
      requestId: requestId ?? this.requestId,
      title: title ?? this.title,
      description: description ?? this.description,
      changesSummary: changesSummary ?? this.changesSummary,
      productName: productName ?? this.productName,
      bankGroup: bankGroup ?? this.bankGroup,
      targetEnvironment: targetEnvironment ?? this.targetEnvironment,
      status: status ?? this.status,
      roomCode: roomCode ?? this.roomCode,
      requestHash: requestHash ?? this.requestHash,
      expiresAt: expiresAt ?? this.expiresAt,
      requestedByName: requestedByName ?? this.requestedByName,
      quorumRequired: quorumRequired ?? this.quorumRequired,
      signedCount: signedCount ?? this.signedCount,
      currentUserRole: currentUserRole is _iefjjvpi.UserRole?
          ? currentUserRole
          : this.currentUserRole,
      currentUserName: currentUserName is String?
          ? currentUserName
          : this.currentUserName,
      canSign: canSign ?? this.canSign,
      motionNonce: motionNonce is String? ? motionNonce : this.motionNonce,
      motionDeadline: motionDeadline is _isc.UndefinedSentinel
          ? this.motionDeadline
          : motionDeadline,
      canSubmitMotion: canSubmitMotion ?? this.canSubmitMotion,
      evidenceName: evidenceName is String? ? evidenceName : this.evidenceName,
      accessCode: accessCode is String? ? accessCode : this.accessCode,
      accessCodeExpiresAt: accessCodeExpiresAt is _isc.UndefinedSentinel
          ? this.accessCodeExpiresAt
          : accessCodeExpiresAt,
      approvers:
          approvers ?? this.approvers.map((e0) => e0.copyWith()).toList(),
    );
  }
}
