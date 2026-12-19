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

abstract class RotatingRoomCode
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RotatingRoomCode._({
    this.id,
    required this.requestId,
    required this.codeSecret,
    required this.currentWindowExpiresAt,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory RotatingRoomCode({
    int? id,
    required int requestId,
    required String codeSecret,
    required DateTime currentWindowExpiresAt,
    DateTime? createdAt,
  }) = _RotatingRoomCodeImpl;

  factory RotatingRoomCode.fromJson(Map<String, dynamic> jsonSerialization) {
    return RotatingRoomCode(
      id: jsonSerialization['id'] as int?,
      requestId: jsonSerialization['requestId'] as int,
      codeSecret: jsonSerialization['codeSecret'] as String,
      currentWindowExpiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['currentWindowExpiresAt'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = RotatingRoomCodeTable();

  static const db = RotatingRoomCodeRepository._();

  @override
  int? id;

  int requestId;

  String codeSecret;

  DateTime currentWindowExpiresAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RotatingRoomCode]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RotatingRoomCode copyWith({
    int? id,
    int? requestId,
    String? codeSecret,
    DateTime? currentWindowExpiresAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RotatingRoomCode',
      if (id != null) 'id': id,
      'requestId': requestId,
      'codeSecret': codeSecret,
      'currentWindowExpiresAt': currentWindowExpiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static RotatingRoomCodeInclude include() {
    return RotatingRoomCodeInclude._();
  }

  static RotatingRoomCodeIncludeList includeList({
    _is.WhereExpressionBuilder<RotatingRoomCodeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RotatingRoomCodeTable>? orderBy,
    _is.OrderByListBuilder<RotatingRoomCodeTable>? orderByList,
    RotatingRoomCodeInclude? include,
  }) {
    return RotatingRoomCodeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RotatingRoomCode.t),
      orderByList: orderByList?.call(RotatingRoomCode.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RotatingRoomCodeImpl extends RotatingRoomCode {
  _RotatingRoomCodeImpl({
    int? id,
    required int requestId,
    required String codeSecret,
    required DateTime currentWindowExpiresAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         requestId: requestId,
         codeSecret: codeSecret,
         currentWindowExpiresAt: currentWindowExpiresAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RotatingRoomCode]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RotatingRoomCode copyWith({
    Object? id = _Undefined,
    int? requestId,
    String? codeSecret,
    DateTime? currentWindowExpiresAt,
    DateTime? createdAt,
  }) {
    return RotatingRoomCode(
      id: id is int? ? id : this.id,
      requestId: requestId ?? this.requestId,
      codeSecret: codeSecret ?? this.codeSecret,
      currentWindowExpiresAt:
          currentWindowExpiresAt ?? this.currentWindowExpiresAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RotatingRoomCodeUpdateTable
    extends _is.UpdateTable<RotatingRoomCodeTable> {
  RotatingRoomCodeUpdateTable(super.table);

  _is.ColumnValue<int, int> requestId(int value) => _is.ColumnValue(
    table.requestId,
    value,
  );

  _is.ColumnValue<String, String> codeSecret(String value) => _is.ColumnValue(
    table.codeSecret,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> currentWindowExpiresAt(DateTime value) =>
      _is.ColumnValue(
        table.currentWindowExpiresAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RotatingRoomCodeTable extends _is.Table<int?> {
  RotatingRoomCodeTable({super.tableRelation})
    : super(tableName: 'rotating_room_code') {
    updateTable = RotatingRoomCodeUpdateTable(this);
    requestId = _is.ColumnInt(
      'requestId',
      this,
    );
    codeSecret = _is.ColumnString(
      'codeSecret',
      this,
    );
    currentWindowExpiresAt = _is.ColumnDateTime(
      'currentWindowExpiresAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final RotatingRoomCodeUpdateTable updateTable;

  late final _is.ColumnInt requestId;

  late final _is.ColumnString codeSecret;

  late final _is.ColumnDateTime currentWindowExpiresAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    requestId,
    codeSecret,
    currentWindowExpiresAt,
    createdAt,
  ];
}

class RotatingRoomCodeInclude extends _is.IncludeObject {
  RotatingRoomCodeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RotatingRoomCode.t;
}

class RotatingRoomCodeIncludeList extends _is.IncludeList {
  RotatingRoomCodeIncludeList._({
    _is.WhereExpressionBuilder<RotatingRoomCodeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RotatingRoomCode.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RotatingRoomCode.t;
}

class RotatingRoomCodeRepository {
  const RotatingRoomCodeRepository._();

  /// Returns a list of [RotatingRoomCode]s matching the given query parameters.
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
  Future<List<RotatingRoomCode>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RotatingRoomCodeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RotatingRoomCodeTable>? orderBy,
    _is.OrderByListBuilder<RotatingRoomCodeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RotatingRoomCode>(
      where: where?.call(RotatingRoomCode.t),
      orderBy: orderBy?.call(RotatingRoomCode.t),
      orderByList: orderByList?.call(RotatingRoomCode.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RotatingRoomCode]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RotatingRoomCode.t`.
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
  _ida.Stream<List<RotatingRoomCode>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RotatingRoomCodeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RotatingRoomCodeTable>? orderBy,
    _is.OrderByListBuilder<RotatingRoomCodeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RotatingRoomCode>(
      where: where?.call(RotatingRoomCode.t),
      orderBy: orderBy?.call(RotatingRoomCode.t),
      orderByList: orderByList?.call(RotatingRoomCode.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RotatingRoomCode] matching the given query parameters.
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
  Future<RotatingRoomCode?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RotatingRoomCodeTable>? where,
    int? offset,
    _is.OrderByBuilder<RotatingRoomCodeTable>? orderBy,
    _is.OrderByListBuilder<RotatingRoomCodeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RotatingRoomCode>(
      where: where?.call(RotatingRoomCode.t),
      orderBy: orderBy?.call(RotatingRoomCode.t),
      orderByList: orderByList?.call(RotatingRoomCode.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RotatingRoomCode] by its [id] or null if no such row exists.
  Future<RotatingRoomCode?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RotatingRoomCode>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RotatingRoomCode]s in the list and returns the inserted rows.
  ///
  /// The returned [RotatingRoomCode]s will have their `id` fields set.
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
  Future<List<RotatingRoomCode>> insert(
    _is.DatabaseSession session,
    List<RotatingRoomCode> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RotatingRoomCode>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RotatingRoomCode] and returns the inserted row.
  ///
  /// The returned [RotatingRoomCode] will have its `id` field set.
  Future<RotatingRoomCode> insertRow(
    _is.DatabaseSession session,
    RotatingRoomCode row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RotatingRoomCode>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RotatingRoomCode]s in the list and returns the resulting rows.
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
  /// The returned [RotatingRoomCode]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RotatingRoomCode>> upsert(
    _is.DatabaseSession session,
    List<RotatingRoomCode> rows, {
    required _is.ColumnSelections<RotatingRoomCodeTable> conflictColumns,
    _is.ColumnSelections<RotatingRoomCodeTable>? updateColumns,
    _is.WhereExpressionBuilder<RotatingRoomCodeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RotatingRoomCode>(
      rows,
      conflictColumns: conflictColumns(RotatingRoomCode.t),
      updateColumns: updateColumns?.call(RotatingRoomCode.t),
      updateWhere: updateWhere?.call(RotatingRoomCode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RotatingRoomCode] and returns the resulting row.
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
  /// The returned [RotatingRoomCode] will have its `id` field set.
  Future<RotatingRoomCode?> upsertRow(
    _is.DatabaseSession session,
    RotatingRoomCode row, {
    required _is.ColumnSelections<RotatingRoomCodeTable> conflictColumns,
    _is.ColumnSelections<RotatingRoomCodeTable>? updateColumns,
    _is.WhereExpressionBuilder<RotatingRoomCodeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RotatingRoomCode>(
      row,
      conflictColumns: conflictColumns(RotatingRoomCode.t),
      updateColumns: updateColumns?.call(RotatingRoomCode.t),
      updateWhere: updateWhere?.call(RotatingRoomCode.t),
      transaction: transaction,
    );
  }

  /// Updates all [RotatingRoomCode]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RotatingRoomCode>> update(
    _is.DatabaseSession session,
    List<RotatingRoomCode> rows, {
    _is.ColumnSelections<RotatingRoomCodeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RotatingRoomCode>(
      rows,
      columns: columns?.call(RotatingRoomCode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RotatingRoomCode]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RotatingRoomCode> updateRow(
    _is.DatabaseSession session,
    RotatingRoomCode row, {
    _is.ColumnSelections<RotatingRoomCodeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RotatingRoomCode>(
      row,
      columns: columns?.call(RotatingRoomCode.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RotatingRoomCode] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RotatingRoomCode?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RotatingRoomCodeUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RotatingRoomCode>(
      id,
      columnValues: columnValues(RotatingRoomCode.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RotatingRoomCode]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RotatingRoomCode>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RotatingRoomCodeUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RotatingRoomCodeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RotatingRoomCodeTable>? orderBy,
    _is.OrderByListBuilder<RotatingRoomCodeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RotatingRoomCode>(
      columnValues: columnValues(RotatingRoomCode.t.updateTable),
      where: where(RotatingRoomCode.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RotatingRoomCode.t),
      orderByList: orderByList?.call(RotatingRoomCode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RotatingRoomCode]s in the list and returns the deleted rows.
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
  Future<List<RotatingRoomCode>> delete(
    _is.DatabaseSession session,
    List<RotatingRoomCode> rows, {
    _is.OrderByBuilder<RotatingRoomCodeTable>? orderBy,
    _is.OrderByListBuilder<RotatingRoomCodeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RotatingRoomCode>(
      rows,
      orderBy: orderBy?.call(RotatingRoomCode.t),
      orderByList: orderByList?.call(RotatingRoomCode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RotatingRoomCode].
  Future<RotatingRoomCode> deleteRow(
    _is.DatabaseSession session,
    RotatingRoomCode row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RotatingRoomCode>(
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
  Future<List<RotatingRoomCode>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RotatingRoomCodeTable> where,
    _is.OrderByBuilder<RotatingRoomCodeTable>? orderBy,
    _is.OrderByListBuilder<RotatingRoomCodeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RotatingRoomCode>(
      where: where(RotatingRoomCode.t),
      orderBy: orderBy?.call(RotatingRoomCode.t),
      orderByList: orderByList?.call(RotatingRoomCode.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RotatingRoomCodeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RotatingRoomCode>(
      where: where?.call(RotatingRoomCode.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RotatingRoomCode] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RotatingRoomCodeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RotatingRoomCode>(
      where: where(RotatingRoomCode.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
