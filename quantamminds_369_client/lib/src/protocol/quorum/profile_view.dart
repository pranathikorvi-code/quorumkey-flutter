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
import '../quorum/user_role.dart' as _iefjjvpi;

abstract class ProfileView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProfileView._({
    required this.email,
    required this.displayName,
    required this.role,
  });

  factory ProfileView({
    required String email,
    required String displayName,
    required _iefjjvpi.UserRole role,
  }) = _ProfileViewImpl;

  factory ProfileView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfileView(
      email: jsonSerialization['email'] as String,
      displayName: jsonSerialization['displayName'] as String,
      role: _iefjjvpi.UserRole.fromJson((jsonSerialization['role'] as String)),
    );
  }

  String email;

  String displayName;

  _iefjjvpi.UserRole role;

  /// Returns a shallow copy of this [ProfileView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProfileView copyWith({
    String? email,
    String? displayName,
    _iefjjvpi.UserRole? role,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileView',
      'email': email,
      'displayName': displayName,
      'role': role.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileView',
      'email': email,
      'displayName': displayName,
      'role': role.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProfileViewImpl extends ProfileView {
  _ProfileViewImpl({
    required String email,
    required String displayName,
    required _iefjjvpi.UserRole role,
  }) : super._(
         email: email,
         displayName: displayName,
         role: role,
       );

  /// Returns a shallow copy of this [ProfileView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProfileView copyWith({
    String? email,
    String? displayName,
    _iefjjvpi.UserRole? role,
  }) {
    return ProfileView(
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
    );
  }
}
