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

abstract class RequestApprover
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RequestApprover._({
    this.id,
    required this.requestId,
    required this.authUserId,
    required this.displayName,
    this.signature,
    this.signedAt,
    this.motionConfirmedAt,
  });

  factory RequestApprover({
    int? id,
    required int requestId,
    required _is.UuidValue authUserId,
    required String displayName,
    String? signature,
    DateTime? signedAt,
    DateTime? motionConfirmedAt,
  }) = _RequestApproverImpl;

  factory RequestApprover.fromJson(Map<String, dynamic> jsonSerialization) {
    return RequestApprover(
      id: jsonSerialization['id'] as int?,
      requestId: jsonSerialization['requestId'] as int,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      displayName: jsonSerialization['displayName'] as String,
      signature: jsonSerialization['signature'] as String?,
      signedAt: jsonSerialization['signedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['signedAt']),
      motionConfirmedAt: jsonSerialization['motionConfirmedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['motionConfirmedAt'],
            ),
    );
  }

  static final t = RequestApproverTable();

  static const db = RequestApproverRepository._();

  @override
  int? id;

  int requestId;

  _is.UuidValue authUserId;

  String displayName;

  String? signature;

  DateTime? signedAt;

  DateTime? motionConfirmedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RequestApprover]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RequestApprover copyWith({
    int? id,
    int? requestId,
    _is.UuidValue? authUserId,
    String? displayName,
    String? signature,
    DateTime? signedAt = const _is.$UndefinedDateTime(),
    DateTime? motionConfirmedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RequestApprover',
      if (id != null) 'id': id,
      'requestId': requestId,
      'authUserId': authUserId.toJson(),
      'displayName': displayName,
      if (signature != null) 'signature': signature,
      if (signedAt != null) 'signedAt': signedAt?.toJson(),
      if (motionConfirmedAt != null)
        'motionConfirmedAt': motionConfirmedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RequestApprover',
      if (id != null) 'id': id,
      'requestId': requestId,
      'authUserId': authUserId.toJson(),
      'displayName': displayName,
      if (signature != null) 'signature': signature,
      if (signedAt != null) 'signedAt': signedAt?.toJson(),
      if (motionConfirmedAt != null)
        'motionConfirmedAt': motionConfirmedAt?.toJson(),
    };
  }

  static RequestApproverInclude include() {
    return RequestApproverInclude._();
  }

  static RequestApproverIncludeList includeList({
    _is.WhereExpressionBuilder<RequestApproverTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RequestApproverTable>? orderBy,
    _is.OrderByListBuilder<RequestApproverTable>? orderByList,
    RequestApproverInclude? include,
  }) {
    return RequestApproverIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RequestApprover.t),
      orderByList: orderByList?.call(RequestApprover.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RequestApproverImpl extends RequestApprover {
  _RequestApproverImpl({
    int? id,
    required int requestId,
    required _is.UuidValue authUserId,
    required String displayName,
    String? signature,
    DateTime? signedAt,
    DateTime? motionConfirmedAt,
  }) : super._(
         id: id,
         requestId: requestId,
         authUserId: authUserId,
         displayName: displayName,
         signature: signature,
         signedAt: signedAt,
         motionConfirmedAt: motionConfirmedAt,
       );

  /// Returns a shallow copy of this [RequestApprover]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RequestApprover copyWith({
    Object? id = _Undefined,
    int? requestId,
    _is.UuidValue? authUserId,
    String? displayName,
    Object? signature = _Undefined,
    DateTime? signedAt = const _is.$UndefinedDateTime(),
    DateTime? motionConfirmedAt = const _is.$UndefinedDateTime(),
  }) {
    return RequestApprover(
      id: id is int? ? id : this.id,
      requestId: requestId ?? this.requestId,
      authUserId: authUserId ?? this.authUserId,
      displayName: displayName ?? this.displayName,
      signature: signature is String? ? signature : this.signature,
      signedAt: signedAt is _is.UndefinedSentinel ? this.signedAt : signedAt,
      motionConfirmedAt: motionConfirmedAt is _is.UndefinedSentinel
          ? this.motionConfirmedAt
          : motionConfirmedAt,
    );
  }
}

class RequestApproverUpdateTable extends _is.UpdateTable<RequestApproverTable> {
  RequestApproverUpdateTable(super.table);

  _is.ColumnValue<int, int> requestId(int value) => _is.ColumnValue(
    table.requestId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<String, String> displayName(String value) => _is.ColumnValue(
    table.displayName,
    value,
  );

  _is.ColumnValue<String, String> signature(String? value) => _is.ColumnValue(
    table.signature,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> signedAt(DateTime? value) =>
      _is.ColumnValue(
        table.signedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> motionConfirmedAt(DateTime? value) =>
      _is.ColumnValue(
        table.motionConfirmedAt,
        value,
      );
}

class RequestApproverTable extends _is.Table<int?> {
  RequestApproverTable({super.tableRelation})
    : super(tableName: 'request_approver') {
    updateTable = RequestApproverUpdateTable(this);
    requestId = _is.ColumnInt(
      'requestId',
      this,
    );
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    displayName = _is.ColumnString(
      'displayName',
      this,
    );
    signature = _is.ColumnString(
      'signature',
      this,
    );
    signedAt = _is.ColumnDateTime(
      'signedAt',
      this,
    );
    motionConfirmedAt = _is.ColumnDateTime(
      'motionConfirmedAt',
      this,
    );
  }

  late final RequestApproverUpdateTable updateTable;

  late final _is.ColumnInt requestId;

  late final _is.ColumnUuid authUserId;

  late final _is.ColumnString displayName;

  late final _is.ColumnString signature;

  late final _is.ColumnDateTime signedAt;

  late final _is.ColumnDateTime motionConfirmedAt;

  @override
  List<_is.Column> get columns => [
    id,
    requestId,
    authUserId,
    displayName,
    signature,
    signedAt,
    motionConfirmedAt,
  ];
}

class RequestApproverInclude extends _is.IncludeObject {
  RequestApproverInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RequestApprover.t;
}

class RequestApproverIncludeList extends _is.IncludeList {
  RequestApproverIncludeList._({
    _is.WhereExpressionBuilder<RequestApproverTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RequestApprover.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RequestApprover.t;
}

class RequestApproverRepository {
  const RequestApproverRepository._();

  /// Returns a list of [RequestApprover]s matching the given query parameters.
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
  Future<List<RequestApprover>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RequestApproverTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RequestApproverTable>? orderBy,
    _is.OrderByListBuilder<RequestApproverTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RequestApprover>(
      where: where?.call(RequestApprover.t),
      orderBy: orderBy?.call(RequestApprover.t),
      orderByList: orderByList?.call(RequestApprover.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RequestApprover]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RequestApprover.t`.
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
  _ida.Stream<List<RequestApprover>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RequestApproverTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RequestApproverTable>? orderBy,
    _is.OrderByListBuilder<RequestApproverTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RequestApprover>(
      where: where?.call(RequestApprover.t),
      orderBy: orderBy?.call(RequestApprover.t),
      orderByList: orderByList?.call(RequestApprover.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RequestApprover] matching the given query parameters.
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
  Future<RequestApprover?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RequestApproverTable>? where,
    int? offset,
    _is.OrderByBuilder<RequestApproverTable>? orderBy,
    _is.OrderByListBuilder<RequestApproverTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RequestApprover>(
      where: where?.call(RequestApprover.t),
      orderBy: orderBy?.call(RequestApprover.t),
      orderByList: orderByList?.call(RequestApprover.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RequestApprover] by its [id] or null if no such row exists.
  Future<RequestApprover?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RequestApprover>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RequestApprover]s in the list and returns the inserted rows.
  ///
  /// The returned [RequestApprover]s will have their `id` fields set.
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
  Future<List<RequestApprover>> insert(
    _is.DatabaseSession session,
    List<RequestApprover> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RequestApprover>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RequestApprover] and returns the inserted row.
  ///
  /// The returned [RequestApprover] will have its `id` field set.
  Future<RequestApprover> insertRow(
    _is.DatabaseSession session,
    RequestApprover row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RequestApprover>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RequestApprover]s in the list and returns the resulting rows.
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
  /// The returned [RequestApprover]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RequestApprover>> upsert(
    _is.DatabaseSession session,
    List<RequestApprover> rows, {
    required _is.ColumnSelections<RequestApproverTable> conflictColumns,
    _is.ColumnSelections<RequestApproverTable>? updateColumns,
    _is.WhereExpressionBuilder<RequestApproverTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RequestApprover>(
      rows,
      conflictColumns: conflictColumns(RequestApprover.t),
      updateColumns: updateColumns?.call(RequestApprover.t),
      updateWhere: updateWhere?.call(RequestApprover.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RequestApprover] and returns the resulting row.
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
  /// The returned [RequestApprover] will have its `id` field set.
  Future<RequestApprover?> upsertRow(
    _is.DatabaseSession session,
    RequestApprover row, {
    required _is.ColumnSelections<RequestApproverTable> conflictColumns,
    _is.ColumnSelections<RequestApproverTable>? updateColumns,
    _is.WhereExpressionBuilder<RequestApproverTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RequestApprover>(
      row,
      conflictColumns: conflictColumns(RequestApprover.t),
      updateColumns: updateColumns?.call(RequestApprover.t),
      updateWhere: updateWhere?.call(RequestApprover.t),
      transaction: transaction,
    );
  }

  /// Updates all [RequestApprover]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RequestApprover>> update(
    _is.DatabaseSession session,
    List<RequestApprover> rows, {
    _is.ColumnSelections<RequestApproverTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RequestApprover>(
      rows,
      columns: columns?.call(RequestApprover.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RequestApprover]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RequestApprover> updateRow(
    _is.DatabaseSession session,
    RequestApprover row, {
    _is.ColumnSelections<RequestApproverTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RequestApprover>(
      row,
      columns: columns?.call(RequestApprover.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RequestApprover] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RequestApprover?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RequestApproverUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RequestApprover>(
      id,
      columnValues: columnValues(RequestApprover.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RequestApprover]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RequestApprover>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RequestApproverUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RequestApproverTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RequestApproverTable>? orderBy,
    _is.OrderByListBuilder<RequestApproverTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RequestApprover>(
      columnValues: columnValues(RequestApprover.t.updateTable),
      where: where(RequestApprover.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RequestApprover.t),
      orderByList: orderByList?.call(RequestApprover.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RequestApprover]s in the list and returns the deleted rows.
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
  Future<List<RequestApprover>> delete(
    _is.DatabaseSession session,
    List<RequestApprover> rows, {
    _is.OrderByBuilder<RequestApproverTable>? orderBy,
    _is.OrderByListBuilder<RequestApproverTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RequestApprover>(
      rows,
      orderBy: orderBy?.call(RequestApprover.t),
      orderByList: orderByList?.call(RequestApprover.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RequestApprover].
  Future<RequestApprover> deleteRow(
    _is.DatabaseSession session,
    RequestApprover row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RequestApprover>(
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
  Future<List<RequestApprover>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RequestApproverTable> where,
    _is.OrderByBuilder<RequestApproverTable>? orderBy,
    _is.OrderByListBuilder<RequestApproverTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RequestApprover>(
      where: where(RequestApprover.t),
      orderBy: orderBy?.call(RequestApprover.t),
      orderByList: orderByList?.call(RequestApprover.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RequestApproverTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RequestApprover>(
      where: where?.call(RequestApprover.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RequestApprover] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RequestApproverTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RequestApprover>(
      where: where(RequestApprover.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
