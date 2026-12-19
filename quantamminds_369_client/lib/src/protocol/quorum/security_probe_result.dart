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
import '../quorum/security_probe_kind.dart' as _ixexfghg;

abstract class SecurityProbeResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SecurityProbeResult._({
    required this.kind,
    required this.blocked,
    required this.headline,
    required this.detail,
  });

  factory SecurityProbeResult({
    required _ixexfghg.SecurityProbeKind kind,
    required bool blocked,
    required String headline,
    required String detail,
  }) = _SecurityProbeResultImpl;

  factory SecurityProbeResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return SecurityProbeResult(
      kind: _ixexfghg.SecurityProbeKind.fromJson(
        (jsonSerialization['kind'] as String),
      ),
      blocked: _isc.BoolJsonExtension.fromJson(jsonSerialization['blocked']),
      headline: jsonSerialization['headline'] as String,
      detail: jsonSerialization['detail'] as String,
    );
  }

  _ixexfghg.SecurityProbeKind kind;

  bool blocked;

  String headline;

  String detail;

  /// Returns a shallow copy of this [SecurityProbeResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SecurityProbeResult copyWith({
    _ixexfghg.SecurityProbeKind? kind,
    bool? blocked,
    String? headline,
    String? detail,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SecurityProbeResult',
      'kind': kind.toJson(),
      'blocked': blocked,
      'headline': headline,
      'detail': detail,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SecurityProbeResult',
      'kind': kind.toJson(),
      'blocked': blocked,
      'headline': headline,
      'detail': detail,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SecurityProbeResultImpl extends SecurityProbeResult {
  _SecurityProbeResultImpl({
    required _ixexfghg.SecurityProbeKind kind,
    required bool blocked,
    required String headline,
    required String detail,
  }) : super._(
         kind: kind,
         blocked: blocked,
         headline: headline,
         detail: detail,
       );

  /// Returns a shallow copy of this [SecurityProbeResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SecurityProbeResult copyWith({
    _ixexfghg.SecurityProbeKind? kind,
    bool? blocked,
    String? headline,
    String? detail,
  }) {
    return SecurityProbeResult(
      kind: kind ?? this.kind,
      blocked: blocked ?? this.blocked,
      headline: headline ?? this.headline,
      detail: detail ?? this.detail,
    );
  }
}
