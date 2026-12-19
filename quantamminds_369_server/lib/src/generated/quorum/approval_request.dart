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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import '../quorum/approval_status.dart' as _io2htw7j;
import '../quorum/bank_group.dart' as _id2tocqu;

abstract class ApprovalRequest
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue requestedByAuthUserId,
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
      requestedByAuthUserId: _is.UuidValueJsonExtension.fromJson(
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
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      motionNonce: jsonSerialization['motionNonce'] as String?,
      motionDeadline: jsonSerialization['motionDeadline'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['motionDeadline'],
            ),
      evidencePath: jsonSerialization['evidencePath'] as String?,
      evidenceName: jsonSerialization['evidenceName'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ApprovalRequestTable();

  static const db = ApprovalRequestRepository._();

  @override
  int? id;

  String title;

  String description;

  String changesSummary;

  String productName;

  _id2tocqu.BankGroup bankGroup;

  String targetEnvironment;

  _is.UuidValue requestedByAuthUserId;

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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ApprovalRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ApprovalRequest copyWith({
    int? id,
    String? title,
    String? description,
    String? changesSummary,
    String? productName,
    _id2tocqu.BankGroup? bankGroup,
    String? targetEnvironment,
    _is.UuidValue? requestedByAuthUserId,
    String? requestedByName,
    String? roomCode,
    _io2htw7j.ApprovalStatus? status,
    String? requestHash,
    DateTime? expiresAt,
    String? motionNonce,
    DateTime? motionDeadline = const _is.$UndefinedDateTime(),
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

  static ApprovalRequestInclude include() {
    return ApprovalRequestInclude._();
  }

  static ApprovalRequestIncludeList includeList({
    _is.WhereExpressionBuilder<ApprovalRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ApprovalRequestTable>? orderBy,
    _is.OrderByListBuilder<ApprovalRequestTable>? orderByList,
    ApprovalRequestInclude? include,
  }) {
    return ApprovalRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ApprovalRequest.t),
      orderByList: orderByList?.call(ApprovalRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
    required _is.UuidValue requestedByAuthUserId,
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
  @_is.useResult
  @override
  ApprovalRequest copyWith({
    Object? id = _Undefined,
    String? title,
    String? description,
    String? changesSummary,
    String? productName,
    _id2tocqu.BankGroup? bankGroup,
    String? targetEnvironment,
    _is.UuidValue? requestedByAuthUserId,
    String? requestedByName,
    String? roomCode,
    _io2htw7j.ApprovalStatus? status,
    String? requestHash,
    DateTime? expiresAt,
    Object? motionNonce = _Undefined,
    DateTime? motionDeadline = const _is.$UndefinedDateTime(),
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
      motionDeadline: motionDeadline is _is.UndefinedSentinel
          ? this.motionDeadline
          : motionDeadline,
      evidencePath: evidencePath is String? ? evidencePath : this.evidencePath,
      evidenceName: evidenceName is String? ? evidenceName : this.evidenceName,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ApprovalRequestUpdateTable extends _is.UpdateTable<ApprovalRequestTable> {
  ApprovalRequestUpdateTable(super.table);

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> changesSummary(String value) =>
      _is.ColumnValue(
        table.changesSummary,
        value,
      );

  _is.ColumnValue<String, String> productName(String value) => _is.ColumnValue(
    table.productName,
    value,
  );

  _is.ColumnValue<_id2tocqu.BankGroup, _id2tocqu.BankGroup> bankGroup(
    _id2tocqu.BankGroup value,
  ) => _is.ColumnValue(
    table.bankGroup,
    value,
  );

  _is.ColumnValue<String, String> targetEnvironment(String value) =>
      _is.ColumnValue(
        table.targetEnvironment,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> requestedByAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.requestedByAuthUserId,
    value,
  );

  _is.ColumnValue<String, String> requestedByName(String value) =>
      _is.ColumnValue(
        table.requestedByName,
        value,
      );

  _is.ColumnValue<String, String> roomCode(String value) => _is.ColumnValue(
    table.roomCode,
    value,
  );

  _is.ColumnValue<_io2htw7j.ApprovalStatus, _io2htw7j.ApprovalStatus> status(
    _io2htw7j.ApprovalStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> requestHash(String value) => _is.ColumnValue(
    table.requestHash,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<String, String> motionNonce(String? value) => _is.ColumnValue(
    table.motionNonce,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> motionDeadline(DateTime? value) =>
      _is.ColumnValue(
        table.motionDeadline,
        value,
      );

  _is.ColumnValue<String, String> evidencePath(String? value) =>
      _is.ColumnValue(
        table.evidencePath,
        value,
      );

  _is.ColumnValue<String, String> evidenceName(String? value) =>
      _is.ColumnValue(
        table.evidenceName,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ApprovalRequestTable extends _is.Table<int?> {
  ApprovalRequestTable({super.tableRelation})
    : super(tableName: 'approval_request') {
    updateTable = ApprovalRequestUpdateTable(this);
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    changesSummary = _is.ColumnString(
      'changesSummary',
      this,
      hasDefault: true,
    );
    productName = _is.ColumnString(
      'productName',
      this,
      hasDefault: true,
    );
    bankGroup = _is.ColumnEnum(
      'bankGroup',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    targetEnvironment = _is.ColumnString(
      'targetEnvironment',
      this,
    );
    requestedByAuthUserId = _is.ColumnUuid(
      'requestedByAuthUserId',
      this,
    );
    requestedByName = _is.ColumnString(
      'requestedByName',
      this,
    );
    roomCode = _is.ColumnString(
      'roomCode',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    requestHash = _is.ColumnString(
      'requestHash',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    motionNonce = _is.ColumnString(
      'motionNonce',
      this,
    );
    motionDeadline = _is.ColumnDateTime(
      'motionDeadline',
      this,
    );
    evidencePath = _is.ColumnString(
      'evidencePath',
      this,
    );
    evidenceName = _is.ColumnString(
      'evidenceName',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ApprovalRequestUpdateTable updateTable;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnString changesSummary;

  late final _is.ColumnString productName;

  late final _is.ColumnEnum<_id2tocqu.BankGroup> bankGroup;

  late final _is.ColumnString targetEnvironment;

  late final _is.ColumnUuid requestedByAuthUserId;

  late final _is.ColumnString requestedByName;

  late final _is.ColumnString roomCode;

  late final _is.ColumnEnum<_io2htw7j.ApprovalStatus> status;

  late final _is.ColumnString requestHash;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnString motionNonce;

  late final _is.ColumnDateTime motionDeadline;

  late final _is.ColumnString evidencePath;

  late final _is.ColumnString evidenceName;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    title,
    description,
    changesSummary,
    productName,
    bankGroup,
    targetEnvironment,
    requestedByAuthUserId,
    requestedByName,
    roomCode,
    status,
    requestHash,
    expiresAt,
    motionNonce,
    motionDeadline,
    evidencePath,
    evidenceName,
    createdAt,
  ];
}

class ApprovalRequestInclude extends _is.IncludeObject {
  ApprovalRequestInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ApprovalRequest.t;
}

class ApprovalRequestIncludeList extends _is.IncludeList {
  ApprovalRequestIncludeList._({
    _is.WhereExpressionBuilder<ApprovalRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ApprovalRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ApprovalRequest.t;
}

class ApprovalRequestRepository {
  const ApprovalRequestRepository._();

  /// Returns a list of [ApprovalRequest]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ApprovalRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ApprovalRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ApprovalRequestTable>? orderBy,
    _is.OrderByListBuilder<ApprovalRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ApprovalRequest>(
      where: where?.call(ApprovalRequest.t),
      orderBy: orderBy?.call(ApprovalRequest.t),
      orderByList: orderByList?.call(ApprovalRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ApprovalRequest]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `ApprovalRequest.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<ApprovalRequest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ApprovalRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ApprovalRequestTable>? orderBy,
    _is.OrderByListBuilder<ApprovalRequestTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ApprovalRequest>(
      where: where?.call(ApprovalRequest.t),
      orderBy: orderBy?.call(ApprovalRequest.t),
      orderByList: orderByList?.call(ApprovalRequest.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ApprovalRequest] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ApprovalRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ApprovalRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<ApprovalRequestTable>? orderBy,
    _is.OrderByListBuilder<ApprovalRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ApprovalRequest>(
      where: where?.call(ApprovalRequest.t),
      orderBy: orderBy?.call(ApprovalRequest.t),
      orderByList: orderByList?.call(ApprovalRequest.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ApprovalRequest] by its [id] or null if no such row exists.
  Future<ApprovalRequest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ApprovalRequest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ApprovalRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [ApprovalRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ApprovalRequest>> insert(
    _is.DatabaseSession session,
    List<ApprovalRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ApprovalRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ApprovalRequest] and returns the inserted row.
  ///
  /// The returned [ApprovalRequest] will have its `id` field set.
  Future<ApprovalRequest> insertRow(
    _is.DatabaseSession session,
    ApprovalRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ApprovalRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ApprovalRequest]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [ApprovalRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ApprovalRequest>> upsert(
    _is.DatabaseSession session,
    List<ApprovalRequest> rows, {
    required _is.ColumnSelections<ApprovalRequestTable> conflictColumns,
    _is.ColumnSelections<ApprovalRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<ApprovalRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ApprovalRequest>(
      rows,
      conflictColumns: conflictColumns(ApprovalRequest.t),
      updateColumns: updateColumns?.call(ApprovalRequest.t),
      updateWhere: updateWhere?.call(ApprovalRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ApprovalRequest] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [ApprovalRequest] will have its `id` field set.
  Future<ApprovalRequest?> upsertRow(
    _is.DatabaseSession session,
    ApprovalRequest row, {
    required _is.ColumnSelections<ApprovalRequestTable> conflictColumns,
    _is.ColumnSelections<ApprovalRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<ApprovalRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ApprovalRequest>(
      row,
      conflictColumns: conflictColumns(ApprovalRequest.t),
      updateColumns: updateColumns?.call(ApprovalRequest.t),
      updateWhere: updateWhere?.call(ApprovalRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [ApprovalRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ApprovalRequest>> update(
    _is.DatabaseSession session,
    List<ApprovalRequest> rows, {
    _is.ColumnSelections<ApprovalRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ApprovalRequest>(
      rows,
      columns: columns?.call(ApprovalRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ApprovalRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ApprovalRequest> updateRow(
    _is.DatabaseSession session,
    ApprovalRequest row, {
    _is.ColumnSelections<ApprovalRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ApprovalRequest>(
      row,
      columns: columns?.call(ApprovalRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ApprovalRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ApprovalRequest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ApprovalRequestUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ApprovalRequest>(
      id,
      columnValues: columnValues(ApprovalRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ApprovalRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ApprovalRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ApprovalRequestUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ApprovalRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ApprovalRequestTable>? orderBy,
    _is.OrderByListBuilder<ApprovalRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ApprovalRequest>(
      columnValues: columnValues(ApprovalRequest.t.updateTable),
      where: where(ApprovalRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ApprovalRequest.t),
      orderByList: orderByList?.call(ApprovalRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ApprovalRequest]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ApprovalRequest>> delete(
    _is.DatabaseSession session,
    List<ApprovalRequest> rows, {
    _is.OrderByBuilder<ApprovalRequestTable>? orderBy,
    _is.OrderByListBuilder<ApprovalRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ApprovalRequest>(
      rows,
      orderBy: orderBy?.call(ApprovalRequest.t),
      orderByList: orderByList?.call(ApprovalRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ApprovalRequest].
  Future<ApprovalRequest> deleteRow(
    _is.DatabaseSession session,
    ApprovalRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ApprovalRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ApprovalRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ApprovalRequestTable> where,
    _is.OrderByBuilder<ApprovalRequestTable>? orderBy,
    _is.OrderByListBuilder<ApprovalRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ApprovalRequest>(
      where: where(ApprovalRequest.t),
      orderBy: orderBy?.call(ApprovalRequest.t),
      orderByList: orderByList?.call(ApprovalRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ApprovalRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ApprovalRequest>(
      where: where?.call(ApprovalRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ApprovalRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ApprovalRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ApprovalRequest>(
      where: where(ApprovalRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
