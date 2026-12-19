/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:quantamminds_369_server/src/generated/quorum/app_user.dart'
    as _ifmsxgco;
import 'package:quantamminds_369_server/src/generated/quorum/audit_entry_view.dart'
    as _im1b4qi5;
import 'package:quantamminds_369_server/src/generated/quorum/request_summary.dart'
    as _iejwqcij;
import 'package:quantamminds_369_server/src/generated/quorum/user_directory_entry.dart'
    as _iizcxb1g;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'quorum/app_user.dart' as _iwx9kx8t;
import 'quorum/approval_request.dart' as _i9kyjxz7;
import 'quorum/approval_status.dart' as _iq2dtaek;
import 'quorum/approver_status.dart' as _if48vva5;
import 'quorum/audit_chain_result.dart' as _ihl05kwj;
import 'quorum/audit_entry.dart' as _in6yzbql;
import 'quorum/audit_entry_view.dart' as _i3jt8fea;
import 'quorum/bank_group.dart' as _iwgkabkf;
import 'quorum/created_request.dart' as _iwo05tpr;
import 'quorum/evidence_file.dart' as _irw48juw;
import 'quorum/evidence_upload_ticket.dart' as _irzy3j3h;
import 'quorum/profile_view.dart' as _iu7aqtnp;
import 'quorum/quorum_exception.dart' as _iny87pv8;
import 'quorum/request_approver.dart' as _imuoz6lb;
import 'quorum/request_summary.dart' as _i20jhxuo;
import 'quorum/room_state.dart' as _iicgsr6s;
import 'quorum/rotating_room_code.dart' as _i9e4qmnx;
import 'quorum/security_probe_kind.dart' as _iewv5d62;
import 'quorum/security_probe_result.dart' as _izqw2kaz;
import 'quorum/signing_key.dart' as _ikvqt3ro;
import 'quorum/user_directory_entry.dart' as _ipcpe7oq;
import 'quorum/user_role.dart' as _i9tjr2ai;
export 'quorum/app_user.dart';
export 'quorum/approval_request.dart';
export 'quorum/approval_status.dart';
export 'quorum/approver_status.dart';
export 'quorum/audit_chain_result.dart';
export 'quorum/audit_entry.dart';
export 'quorum/audit_entry_view.dart';
export 'quorum/bank_group.dart';
export 'quorum/created_request.dart';
export 'quorum/evidence_file.dart';
export 'quorum/evidence_upload_ticket.dart';
export 'quorum/profile_view.dart';
export 'quorum/quorum_exception.dart';
export 'quorum/request_approver.dart';
export 'quorum/request_summary.dart';
export 'quorum/room_state.dart';
export 'quorum/rotating_room_code.dart';
export 'quorum/security_probe_kind.dart';
export 'quorum/security_probe_result.dart';
export 'quorum/signing_key.dart';
export 'quorum/user_directory_entry.dart';
export 'quorum/user_role.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iwx9kx8t.AppUser>,
          _is.getType<_i9kyjxz7.ApprovalRequest>,
          _is.getType<_iq2dtaek.ApprovalStatus>,
          _is.getType<_if48vva5.ApproverStatus>,
          _is.getType<_ihl05kwj.AuditChainResult>,
          _is.getType<_in6yzbql.AuditEntry>,
          _is.getType<_i3jt8fea.AuditEntryView>,
          _is.getType<_iwgkabkf.BankGroup>,
          _is.getType<_iwo05tpr.CreatedRequest>,
          _is.getType<_irw48juw.EvidenceFile>,
          _is.getType<_irzy3j3h.EvidenceUploadTicket>,
          _is.getType<_iu7aqtnp.ProfileView>,
          _is.getType<_iny87pv8.QuorumException>,
          _is.getType<_imuoz6lb.RequestApprover>,
          _is.getType<_i20jhxuo.RequestSummary>,
          _is.getType<_iicgsr6s.RoomState>,
          _is.getType<_i9e4qmnx.RotatingRoomCode>,
          _is.getType<_iewv5d62.SecurityProbeKind>,
          _is.getType<_izqw2kaz.SecurityProbeResult>,
          _is.getType<_ikvqt3ro.SigningKey>,
          _is.getType<_ipcpe7oq.UserDirectoryEntry>,
          _is.getType<_i9tjr2ai.UserRole>,
          _is.getType<_iwx9kx8t.AppUser?>,
          _is.getType<_i9kyjxz7.ApprovalRequest?>,
          _is.getType<_iq2dtaek.ApprovalStatus?>,
          _is.getType<_if48vva5.ApproverStatus?>,
          _is.getType<_ihl05kwj.AuditChainResult?>,
          _is.getType<_in6yzbql.AuditEntry?>,
          _is.getType<_i3jt8fea.AuditEntryView?>,
          _is.getType<_iwgkabkf.BankGroup?>,
          _is.getType<_iwo05tpr.CreatedRequest?>,
          _is.getType<_irw48juw.EvidenceFile?>,
          _is.getType<_irzy3j3h.EvidenceUploadTicket?>,
          _is.getType<_iu7aqtnp.ProfileView?>,
          _is.getType<_iny87pv8.QuorumException?>,
          _is.getType<_imuoz6lb.RequestApprover?>,
          _is.getType<_i20jhxuo.RequestSummary?>,
          _is.getType<_iicgsr6s.RoomState?>,
          _is.getType<_i9e4qmnx.RotatingRoomCode?>,
          _is.getType<_iewv5d62.SecurityProbeKind?>,
          _is.getType<_izqw2kaz.SecurityProbeResult?>,
          _is.getType<_ikvqt3ro.SigningKey?>,
          _is.getType<_ipcpe7oq.UserDirectoryEntry?>,
          _is.getType<_i9tjr2ai.UserRole?>,
          _is.getType<List<_if48vva5.ApproverStatus>>,
          _is.getType<List<_iejwqcij.RequestSummary>>,
          _is.getType<List<_im1b4qi5.AuditEntryView>>,
          _is.getType<List<_iizcxb1g.UserDirectoryEntry>>,
          _is.getType<List<_ifmsxgco.AppUser>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'AppUser',
          'ApprovalRequest',
          'ApprovalStatus',
          'ApproverStatus',
          'AuditChainResult',
          'AuditEntry',
          'AuditEntryView',
          'BankGroup',
          'CreatedRequest',
          'EvidenceFile',
          'EvidenceUploadTicket',
          'ProfileView',
          'QuorumException',
          'RequestApprover',
          'RequestSummary',
          'RoomState',
          'RotatingRoomCode',
          'SecurityProbeKind',
          'SecurityProbeResult',
          'SigningKey',
          'UserDirectoryEntry',
          'UserRole',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'app_user',
      dartName: 'AppUser',
      schema: 'public',
      module: 'quantamminds_369',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:UserRole',
        ),
        _isp.ColumnDefinition(
          name: 'isArchived',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_user_auth_user_id_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'app_user_email_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'approval_request',
      dartName: 'ApprovalRequest',
      schema: 'public',
      module: 'quantamminds_369',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'changesSummary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'productName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'bankGroup',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:BankGroup',
          columnDefault: '\'coreBanking\'',
        ),
        _isp.ColumnDefinition(
          name: 'targetEnvironment',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'requestedByAuthUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'requestedByName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'roomCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ApprovalStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'requestHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'motionNonce',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'motionDeadline',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'evidencePath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'approval_request_room_code_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'audit_entry',
      dartName: 'AuditEntry',
      schema: 'public',
      module: 'quantamminds_369',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'requestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'action',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'details',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'prevHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'evidence_file',
      dartName: 'EvidenceFile',
      schema: 'public',
      module: 'quantamminds_369',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'requestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'fileName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'mimeType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sizeBytes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'storagePath',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sha256Hash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'uploadedBy',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'evidence_file_fk_0',
          columns: ['requestId'],
          referenceTable: 'approval_request',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'evidence_file_request_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'requestId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'request_approver',
      dartName: 'RequestApprover',
      schema: 'public',
      module: 'quantamminds_369',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'requestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'signature',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'signedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'motionConfirmedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'request_approver_fk_0',
          columns: ['requestId'],
          referenceTable: 'approval_request',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'rotating_room_code',
      dartName: 'RotatingRoomCode',
      schema: 'public',
      module: 'quantamminds_369',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'requestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'codeSecret',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'currentWindowExpiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'rotating_room_code_fk_0',
          columns: ['requestId'],
          referenceTable: 'approval_request',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'rotating_room_code_request_id_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'requestId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'signing_key',
      dartName: 'SigningKey',
      schema: 'public',
      module: 'quantamminds_369',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'publicKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'signing_key_auth_user',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iwx9kx8t.AppUser) {
      return _iwx9kx8t.AppUser.fromJson(data) as T;
    }
    if (t == _i9kyjxz7.ApprovalRequest) {
      return _i9kyjxz7.ApprovalRequest.fromJson(data) as T;
    }
    if (t == _iq2dtaek.ApprovalStatus) {
      return _iq2dtaek.ApprovalStatus.fromJson(data) as T;
    }
    if (t == _if48vva5.ApproverStatus) {
      return _if48vva5.ApproverStatus.fromJson(data) as T;
    }
    if (t == _ihl05kwj.AuditChainResult) {
      return _ihl05kwj.AuditChainResult.fromJson(data) as T;
    }
    if (t == _in6yzbql.AuditEntry) {
      return _in6yzbql.AuditEntry.fromJson(data) as T;
    }
    if (t == _i3jt8fea.AuditEntryView) {
      return _i3jt8fea.AuditEntryView.fromJson(data) as T;
    }
    if (t == _iwgkabkf.BankGroup) {
      return _iwgkabkf.BankGroup.fromJson(data) as T;
    }
    if (t == _iwo05tpr.CreatedRequest) {
      return _iwo05tpr.CreatedRequest.fromJson(data) as T;
    }
    if (t == _irw48juw.EvidenceFile) {
      return _irw48juw.EvidenceFile.fromJson(data) as T;
    }
    if (t == _irzy3j3h.EvidenceUploadTicket) {
      return _irzy3j3h.EvidenceUploadTicket.fromJson(data) as T;
    }
    if (t == _iu7aqtnp.ProfileView) {
      return _iu7aqtnp.ProfileView.fromJson(data) as T;
    }
    if (t == _iny87pv8.QuorumException) {
      return _iny87pv8.QuorumException.fromJson(data) as T;
    }
    if (t == _imuoz6lb.RequestApprover) {
      return _imuoz6lb.RequestApprover.fromJson(data) as T;
    }
    if (t == _i20jhxuo.RequestSummary) {
      return _i20jhxuo.RequestSummary.fromJson(data) as T;
    }
    if (t == _iicgsr6s.RoomState) {
      return _iicgsr6s.RoomState.fromJson(data) as T;
    }
    if (t == _i9e4qmnx.RotatingRoomCode) {
      return _i9e4qmnx.RotatingRoomCode.fromJson(data) as T;
    }
    if (t == _iewv5d62.SecurityProbeKind) {
      return _iewv5d62.SecurityProbeKind.fromJson(data) as T;
    }
    if (t == _izqw2kaz.SecurityProbeResult) {
      return _izqw2kaz.SecurityProbeResult.fromJson(data) as T;
    }
    if (t == _ikvqt3ro.SigningKey) {
      return _ikvqt3ro.SigningKey.fromJson(data) as T;
    }
    if (t == _ipcpe7oq.UserDirectoryEntry) {
      return _ipcpe7oq.UserDirectoryEntry.fromJson(data) as T;
    }
    if (t == _i9tjr2ai.UserRole) {
      return _i9tjr2ai.UserRole.fromJson(data) as T;
    }
    if (t == _is.getType<_iwx9kx8t.AppUser?>()) {
      return (data != null ? _iwx9kx8t.AppUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9kyjxz7.ApprovalRequest?>()) {
      return (data != null ? _i9kyjxz7.ApprovalRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iq2dtaek.ApprovalStatus?>()) {
      return (data != null ? _iq2dtaek.ApprovalStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_if48vva5.ApproverStatus?>()) {
      return (data != null ? _if48vva5.ApproverStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihl05kwj.AuditChainResult?>()) {
      return (data != null ? _ihl05kwj.AuditChainResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_in6yzbql.AuditEntry?>()) {
      return (data != null ? _in6yzbql.AuditEntry.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3jt8fea.AuditEntryView?>()) {
      return (data != null ? _i3jt8fea.AuditEntryView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iwgkabkf.BankGroup?>()) {
      return (data != null ? _iwgkabkf.BankGroup.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iwo05tpr.CreatedRequest?>()) {
      return (data != null ? _iwo05tpr.CreatedRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_irw48juw.EvidenceFile?>()) {
      return (data != null ? _irw48juw.EvidenceFile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_irzy3j3h.EvidenceUploadTicket?>()) {
      return (data != null
              ? _irzy3j3h.EvidenceUploadTicket.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iu7aqtnp.ProfileView?>()) {
      return (data != null ? _iu7aqtnp.ProfileView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iny87pv8.QuorumException?>()) {
      return (data != null ? _iny87pv8.QuorumException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imuoz6lb.RequestApprover?>()) {
      return (data != null ? _imuoz6lb.RequestApprover.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i20jhxuo.RequestSummary?>()) {
      return (data != null ? _i20jhxuo.RequestSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iicgsr6s.RoomState?>()) {
      return (data != null ? _iicgsr6s.RoomState.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i9e4qmnx.RotatingRoomCode?>()) {
      return (data != null ? _i9e4qmnx.RotatingRoomCode.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iewv5d62.SecurityProbeKind?>()) {
      return (data != null ? _iewv5d62.SecurityProbeKind.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izqw2kaz.SecurityProbeResult?>()) {
      return (data != null
              ? _izqw2kaz.SecurityProbeResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ikvqt3ro.SigningKey?>()) {
      return (data != null ? _ikvqt3ro.SigningKey.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipcpe7oq.UserDirectoryEntry?>()) {
      return (data != null ? _ipcpe7oq.UserDirectoryEntry.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9tjr2ai.UserRole?>()) {
      return (data != null ? _i9tjr2ai.UserRole.fromJson(data) : null) as T;
    }
    if (t == List<_if48vva5.ApproverStatus>) {
      return (data as List)
              .map((e) => deserialize<_if48vva5.ApproverStatus>(e))
              .toList()
          as T;
    }
    if (t == List<_iejwqcij.RequestSummary>) {
      return (data as List)
              .map((e) => deserialize<_iejwqcij.RequestSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_im1b4qi5.AuditEntryView>) {
      return (data as List)
              .map((e) => deserialize<_im1b4qi5.AuditEntryView>(e))
              .toList()
          as T;
    }
    if (t == List<_iizcxb1g.UserDirectoryEntry>) {
      return (data as List)
              .map((e) => deserialize<_iizcxb1g.UserDirectoryEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_ifmsxgco.AppUser>) {
      return (data as List)
              .map((e) => deserialize<_ifmsxgco.AppUser>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iwx9kx8t.AppUser => 'AppUser',
      _i9kyjxz7.ApprovalRequest => 'ApprovalRequest',
      _iq2dtaek.ApprovalStatus => 'ApprovalStatus',
      _if48vva5.ApproverStatus => 'ApproverStatus',
      _ihl05kwj.AuditChainResult => 'AuditChainResult',
      _in6yzbql.AuditEntry => 'AuditEntry',
      _i3jt8fea.AuditEntryView => 'AuditEntryView',
      _iwgkabkf.BankGroup => 'BankGroup',
      _iwo05tpr.CreatedRequest => 'CreatedRequest',
      _irw48juw.EvidenceFile => 'EvidenceFile',
      _irzy3j3h.EvidenceUploadTicket => 'EvidenceUploadTicket',
      _iu7aqtnp.ProfileView => 'ProfileView',
      _iny87pv8.QuorumException => 'QuorumException',
      _imuoz6lb.RequestApprover => 'RequestApprover',
      _i20jhxuo.RequestSummary => 'RequestSummary',
      _iicgsr6s.RoomState => 'RoomState',
      _i9e4qmnx.RotatingRoomCode => 'RotatingRoomCode',
      _iewv5d62.SecurityProbeKind => 'SecurityProbeKind',
      _izqw2kaz.SecurityProbeResult => 'SecurityProbeResult',
      _ikvqt3ro.SigningKey => 'SigningKey',
      _ipcpe7oq.UserDirectoryEntry => 'UserDirectoryEntry',
      _i9tjr2ai.UserRole => 'UserRole',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'quantamminds_369.',
        '',
      );
    }

    switch (data) {
      case _iwx9kx8t.AppUser():
        return 'AppUser';
      case _i9kyjxz7.ApprovalRequest():
        return 'ApprovalRequest';
      case _iq2dtaek.ApprovalStatus():
        return 'ApprovalStatus';
      case _if48vva5.ApproverStatus():
        return 'ApproverStatus';
      case _ihl05kwj.AuditChainResult():
        return 'AuditChainResult';
      case _in6yzbql.AuditEntry():
        return 'AuditEntry';
      case _i3jt8fea.AuditEntryView():
        return 'AuditEntryView';
      case _iwgkabkf.BankGroup():
        return 'BankGroup';
      case _iwo05tpr.CreatedRequest():
        return 'CreatedRequest';
      case _irw48juw.EvidenceFile():
        return 'EvidenceFile';
      case _irzy3j3h.EvidenceUploadTicket():
        return 'EvidenceUploadTicket';
      case _iu7aqtnp.ProfileView():
        return 'ProfileView';
      case _iny87pv8.QuorumException():
        return 'QuorumException';
      case _imuoz6lb.RequestApprover():
        return 'RequestApprover';
      case _i20jhxuo.RequestSummary():
        return 'RequestSummary';
      case _iicgsr6s.RoomState():
        return 'RoomState';
      case _i9e4qmnx.RotatingRoomCode():
        return 'RotatingRoomCode';
      case _iewv5d62.SecurityProbeKind():
        return 'SecurityProbeKind';
      case _izqw2kaz.SecurityProbeResult():
        return 'SecurityProbeResult';
      case _ikvqt3ro.SigningKey():
        return 'SigningKey';
      case _ipcpe7oq.UserDirectoryEntry():
        return 'UserDirectoryEntry';
      case _i9tjr2ai.UserRole():
        return 'UserRole';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_iwx9kx8t.AppUser>(data['data']);
    }
    if (dataClassName == 'ApprovalRequest') {
      return deserialize<_i9kyjxz7.ApprovalRequest>(data['data']);
    }
    if (dataClassName == 'ApprovalStatus') {
      return deserialize<_iq2dtaek.ApprovalStatus>(data['data']);
    }
    if (dataClassName == 'ApproverStatus') {
      return deserialize<_if48vva5.ApproverStatus>(data['data']);
    }
    if (dataClassName == 'AuditChainResult') {
      return deserialize<_ihl05kwj.AuditChainResult>(data['data']);
    }
    if (dataClassName == 'AuditEntry') {
      return deserialize<_in6yzbql.AuditEntry>(data['data']);
    }
    if (dataClassName == 'AuditEntryView') {
      return deserialize<_i3jt8fea.AuditEntryView>(data['data']);
    }
    if (dataClassName == 'BankGroup') {
      return deserialize<_iwgkabkf.BankGroup>(data['data']);
    }
    if (dataClassName == 'CreatedRequest') {
      return deserialize<_iwo05tpr.CreatedRequest>(data['data']);
    }
    if (dataClassName == 'EvidenceFile') {
      return deserialize<_irw48juw.EvidenceFile>(data['data']);
    }
    if (dataClassName == 'EvidenceUploadTicket') {
      return deserialize<_irzy3j3h.EvidenceUploadTicket>(data['data']);
    }
    if (dataClassName == 'ProfileView') {
      return deserialize<_iu7aqtnp.ProfileView>(data['data']);
    }
    if (dataClassName == 'QuorumException') {
      return deserialize<_iny87pv8.QuorumException>(data['data']);
    }
    if (dataClassName == 'RequestApprover') {
      return deserialize<_imuoz6lb.RequestApprover>(data['data']);
    }
    if (dataClassName == 'RequestSummary') {
      return deserialize<_i20jhxuo.RequestSummary>(data['data']);
    }
    if (dataClassName == 'RoomState') {
      return deserialize<_iicgsr6s.RoomState>(data['data']);
    }
    if (dataClassName == 'RotatingRoomCode') {
      return deserialize<_i9e4qmnx.RotatingRoomCode>(data['data']);
    }
    if (dataClassName == 'SecurityProbeKind') {
      return deserialize<_iewv5d62.SecurityProbeKind>(data['data']);
    }
    if (dataClassName == 'SecurityProbeResult') {
      return deserialize<_izqw2kaz.SecurityProbeResult>(data['data']);
    }
    if (dataClassName == 'SigningKey') {
      return deserialize<_ikvqt3ro.SigningKey>(data['data']);
    }
    if (dataClassName == 'UserDirectoryEntry') {
      return deserialize<_ipcpe7oq.UserDirectoryEntry>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_i9tjr2ai.UserRole>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('quantamminds_369', this);
    _iacs.Protocol().registerHostProtocol('quantamminds_369', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iwx9kx8t.AppUser:
        return _iwx9kx8t.AppUser.t;
      case _i9kyjxz7.ApprovalRequest:
        return _i9kyjxz7.ApprovalRequest.t;
      case _in6yzbql.AuditEntry:
        return _in6yzbql.AuditEntry.t;
      case _irw48juw.EvidenceFile:
        return _irw48juw.EvidenceFile.t;
      case _imuoz6lb.RequestApprover:
        return _imuoz6lb.RequestApprover.t;
      case _i9e4qmnx.RotatingRoomCode:
        return _i9e4qmnx.RotatingRoomCode.t;
      case _ikvqt3ro.SigningKey:
        return _ikvqt3ro.SigningKey.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'quantamminds_369';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
