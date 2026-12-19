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

abstract class EvidenceFile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EvidenceFile._({
    this.id,
    required this.requestId,
    required this.fileName,
    required this.mimeType,
    required this.sizeBytes,
    required this.storagePath,
    required this.sha256Hash,
    required this.uploadedBy,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory EvidenceFile({
    int? id,
    required int requestId,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required String storagePath,
    required String sha256Hash,
    required _isc.UuidValue uploadedBy,
    DateTime? createdAt,
  }) = _EvidenceFileImpl;

  factory EvidenceFile.fromJson(Map<String, dynamic> jsonSerialization) {
    return EvidenceFile(
      id: jsonSerialization['id'] as int?,
      requestId: jsonSerialization['requestId'] as int,
      fileName: jsonSerialization['fileName'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      storagePath: jsonSerialization['storagePath'] as String,
      sha256Hash: jsonSerialization['sha256Hash'] as String,
      uploadedBy: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['uploadedBy'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int requestId;

  String fileName;

  String mimeType;

  int sizeBytes;

  String storagePath;

  String sha256Hash;

  _isc.UuidValue uploadedBy;

  DateTime createdAt;

  /// Returns a shallow copy of this [EvidenceFile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EvidenceFile copyWith({
    int? id,
    int? requestId,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    String? storagePath,
    String? sha256Hash,
    _isc.UuidValue? uploadedBy,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EvidenceFile',
      if (id != null) 'id': id,
      'requestId': requestId,
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'storagePath': storagePath,
      'sha256Hash': sha256Hash,
      'uploadedBy': uploadedBy.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EvidenceFile',
      if (id != null) 'id': id,
      'requestId': requestId,
      'fileName': fileName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      'storagePath': storagePath,
      'sha256Hash': sha256Hash,
      'uploadedBy': uploadedBy.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EvidenceFileImpl extends EvidenceFile {
  _EvidenceFileImpl({
    int? id,
    required int requestId,
    required String fileName,
    required String mimeType,
    required int sizeBytes,
    required String storagePath,
    required String sha256Hash,
    required _isc.UuidValue uploadedBy,
    DateTime? createdAt,
  }) : super._(
         id: id,
         requestId: requestId,
         fileName: fileName,
         mimeType: mimeType,
         sizeBytes: sizeBytes,
         storagePath: storagePath,
         sha256Hash: sha256Hash,
         uploadedBy: uploadedBy,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [EvidenceFile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EvidenceFile copyWith({
    Object? id = _Undefined,
    int? requestId,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    String? storagePath,
    String? sha256Hash,
    _isc.UuidValue? uploadedBy,
    DateTime? createdAt,
  }) {
    return EvidenceFile(
      id: id is int? ? id : this.id,
      requestId: requestId ?? this.requestId,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      storagePath: storagePath ?? this.storagePath,
      sha256Hash: sha256Hash ?? this.sha256Hash,
      uploadedBy: uploadedBy ?? this.uploadedBy,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
