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

abstract class AuditChainResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuditChainResult._({
    required this.valid,
    required this.checked,
    this.firstBadId,
    this.reason,
  });

  factory AuditChainResult({
    required bool valid,
    required int checked,
    int? firstBadId,
    String? reason,
  }) = _AuditChainResultImpl;

  factory AuditChainResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuditChainResult(
      valid: _isc.BoolJsonExtension.fromJson(jsonSerialization['valid']),
      checked: jsonSerialization['checked'] as int,
      firstBadId: jsonSerialization['firstBadId'] as int?,
      reason: jsonSerialization['reason'] as String?,
    );
  }

  bool valid;

  int checked;

  int? firstBadId;

  String? reason;

  /// Returns a shallow copy of this [AuditChainResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuditChainResult copyWith({
    bool? valid,
    int? checked,
    int? firstBadId,
    String? reason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuditChainResult',
      'valid': valid,
      'checked': checked,
      if (firstBadId != null) 'firstBadId': firstBadId,
      if (reason != null) 'reason': reason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuditChainResult',
      'valid': valid,
      'checked': checked,
      if (firstBadId != null) 'firstBadId': firstBadId,
      if (reason != null) 'reason': reason,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuditChainResultImpl extends AuditChainResult {
  _AuditChainResultImpl({
    required bool valid,
    required int checked,
    int? firstBadId,
    String? reason,
  }) : super._(
         valid: valid,
         checked: checked,
         firstBadId: firstBadId,
         reason: reason,
       );

  /// Returns a shallow copy of this [AuditChainResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuditChainResult copyWith({
    bool? valid,
    int? checked,
    Object? firstBadId = _Undefined,
    Object? reason = _Undefined,
  }) {
    return AuditChainResult(
      valid: valid ?? this.valid,
      checked: checked ?? this.checked,
      firstBadId: firstBadId is int? ? firstBadId : this.firstBadId,
      reason: reason is String? ? reason : this.reason,
    );
  }
}
