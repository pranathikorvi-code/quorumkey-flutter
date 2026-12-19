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

abstract class EvidenceFile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue uploadedBy,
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
      uploadedBy: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['uploadedBy'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = EvidenceFileTable();

  static const db = EvidenceFileRepository._();

  @override
  int? id;

  int requestId;

  String fileName;

  String mimeType;

  int sizeBytes;

  String storagePath;

  String sha256Hash;

  _is.UuidValue uploadedBy;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [EvidenceFile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  EvidenceFile copyWith({
    int? id,
    int? requestId,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    String? storagePath,
    String? sha256Hash,
    _is.UuidValue? uploadedBy,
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

  static EvidenceFileInclude include() {
    return EvidenceFileInclude._();
  }

  static EvidenceFileIncludeList includeList({
    _is.WhereExpressionBuilder<EvidenceFileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EvidenceFileTable>? orderBy,
    _is.OrderByListBuilder<EvidenceFileTable>? orderByList,
    EvidenceFileInclude? include,
  }) {
    return EvidenceFileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EvidenceFile.t),
      orderByList: orderByList?.call(EvidenceFile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
    required _is.UuidValue uploadedBy,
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
  @_is.useResult
  @override
  EvidenceFile copyWith({
    Object? id = _Undefined,
    int? requestId,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
    String? storagePath,
    String? sha256Hash,
    _is.UuidValue? uploadedBy,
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

class EvidenceFileUpdateTable extends _is.UpdateTable<EvidenceFileTable> {
  EvidenceFileUpdateTable(super.table);

  _is.ColumnValue<int, int> requestId(int value) => _is.ColumnValue(
    table.requestId,
    value,
  );

  _is.ColumnValue<String, String> fileName(String value) => _is.ColumnValue(
    table.fileName,
    value,
  );

  _is.ColumnValue<String, String> mimeType(String value) => _is.ColumnValue(
    table.mimeType,
    value,
  );

  _is.ColumnValue<int, int> sizeBytes(int value) => _is.ColumnValue(
    table.sizeBytes,
    value,
  );

  _is.ColumnValue<String, String> storagePath(String value) => _is.ColumnValue(
    table.storagePath,
    value,
  );

  _is.ColumnValue<String, String> sha256Hash(String value) => _is.ColumnValue(
    table.sha256Hash,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> uploadedBy(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.uploadedBy,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class EvidenceFileTable extends _is.Table<int?> {
  EvidenceFileTable({super.tableRelation}) : super(tableName: 'evidence_file') {
    updateTable = EvidenceFileUpdateTable(this);
    requestId = _is.ColumnInt(
      'requestId',
      this,
    );
    fileName = _is.ColumnString(
      'fileName',
      this,
    );
    mimeType = _is.ColumnString(
      'mimeType',
      this,
    );
    sizeBytes = _is.ColumnInt(
      'sizeBytes',
      this,
    );
    storagePath = _is.ColumnString(
      'storagePath',
      this,
    );
    sha256Hash = _is.ColumnString(
      'sha256Hash',
      this,
    );
    uploadedBy = _is.ColumnUuid(
      'uploadedBy',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final EvidenceFileUpdateTable updateTable;

  late final _is.ColumnInt requestId;

  late final _is.ColumnString fileName;

  late final _is.ColumnString mimeType;

  late final _is.ColumnInt sizeBytes;

  late final _is.ColumnString storagePath;

  late final _is.ColumnString sha256Hash;

  late final _is.ColumnUuid uploadedBy;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    requestId,
    fileName,
    mimeType,
    sizeBytes,
    storagePath,
    sha256Hash,
    uploadedBy,
    createdAt,
  ];
}

class EvidenceFileInclude extends _is.IncludeObject {
  EvidenceFileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => EvidenceFile.t;
}

class EvidenceFileIncludeList extends _is.IncludeList {
  EvidenceFileIncludeList._({
    _is.WhereExpressionBuilder<EvidenceFileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EvidenceFile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => EvidenceFile.t;
}

class EvidenceFileRepository {
  const EvidenceFileRepository._();

  /// Returns a list of [EvidenceFile]s matching the given query parameters.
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
  Future<List<EvidenceFile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EvidenceFileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EvidenceFileTable>? orderBy,
    _is.OrderByListBuilder<EvidenceFileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EvidenceFile>(
      where: where?.call(EvidenceFile.t),
      orderBy: orderBy?.call(EvidenceFile.t),
      orderByList: orderByList?.call(EvidenceFile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [EvidenceFile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `EvidenceFile.t`.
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
  _ida.Stream<List<EvidenceFile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EvidenceFileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EvidenceFileTable>? orderBy,
    _is.OrderByListBuilder<EvidenceFileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<EvidenceFile>(
      where: where?.call(EvidenceFile.t),
      orderBy: orderBy?.call(EvidenceFile.t),
      orderByList: orderByList?.call(EvidenceFile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [EvidenceFile] matching the given query parameters.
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
  Future<EvidenceFile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EvidenceFileTable>? where,
    int? offset,
    _is.OrderByBuilder<EvidenceFileTable>? orderBy,
    _is.OrderByListBuilder<EvidenceFileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EvidenceFile>(
      where: where?.call(EvidenceFile.t),
      orderBy: orderBy?.call(EvidenceFile.t),
      orderByList: orderByList?.call(EvidenceFile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EvidenceFile] by its [id] or null if no such row exists.
  Future<EvidenceFile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EvidenceFile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EvidenceFile]s in the list and returns the inserted rows.
  ///
  /// The returned [EvidenceFile]s will have their `id` fields set.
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
  Future<List<EvidenceFile>> insert(
    _is.DatabaseSession session,
    List<EvidenceFile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<EvidenceFile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [EvidenceFile] and returns the inserted row.
  ///
  /// The returned [EvidenceFile] will have its `id` field set.
  Future<EvidenceFile> insertRow(
    _is.DatabaseSession session,
    EvidenceFile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<EvidenceFile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [EvidenceFile]s in the list and returns the resulting rows.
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
  /// The returned [EvidenceFile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EvidenceFile>> upsert(
    _is.DatabaseSession session,
    List<EvidenceFile> rows, {
    required _is.ColumnSelections<EvidenceFileTable> conflictColumns,
    _is.ColumnSelections<EvidenceFileTable>? updateColumns,
    _is.WhereExpressionBuilder<EvidenceFileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<EvidenceFile>(
      rows,
      conflictColumns: conflictColumns(EvidenceFile.t),
      updateColumns: updateColumns?.call(EvidenceFile.t),
      updateWhere: updateWhere?.call(EvidenceFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [EvidenceFile] and returns the resulting row.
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
  /// The returned [EvidenceFile] will have its `id` field set.
  Future<EvidenceFile?> upsertRow(
    _is.DatabaseSession session,
    EvidenceFile row, {
    required _is.ColumnSelections<EvidenceFileTable> conflictColumns,
    _is.ColumnSelections<EvidenceFileTable>? updateColumns,
    _is.WhereExpressionBuilder<EvidenceFileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<EvidenceFile>(
      row,
      conflictColumns: conflictColumns(EvidenceFile.t),
      updateColumns: updateColumns?.call(EvidenceFile.t),
      updateWhere: updateWhere?.call(EvidenceFile.t),
      transaction: transaction,
    );
  }

  /// Updates all [EvidenceFile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EvidenceFile>> update(
    _is.DatabaseSession session,
    List<EvidenceFile> rows, {
    _is.ColumnSelections<EvidenceFileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<EvidenceFile>(
      rows,
      columns: columns?.call(EvidenceFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [EvidenceFile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EvidenceFile> updateRow(
    _is.DatabaseSession session,
    EvidenceFile row, {
    _is.ColumnSelections<EvidenceFileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<EvidenceFile>(
      row,
      columns: columns?.call(EvidenceFile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EvidenceFile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EvidenceFile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<EvidenceFileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<EvidenceFile>(
      id,
      columnValues: columnValues(EvidenceFile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EvidenceFile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<EvidenceFile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<EvidenceFileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<EvidenceFileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<EvidenceFileTable>? orderBy,
    _is.OrderByListBuilder<EvidenceFileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<EvidenceFile>(
      columnValues: columnValues(EvidenceFile.t.updateTable),
      where: where(EvidenceFile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EvidenceFile.t),
      orderByList: orderByList?.call(EvidenceFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [EvidenceFile]s in the list and returns the deleted rows.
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
  Future<List<EvidenceFile>> delete(
    _is.DatabaseSession session,
    List<EvidenceFile> rows, {
    _is.OrderByBuilder<EvidenceFileTable>? orderBy,
    _is.OrderByListBuilder<EvidenceFileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<EvidenceFile>(
      rows,
      orderBy: orderBy?.call(EvidenceFile.t),
      orderByList: orderByList?.call(EvidenceFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [EvidenceFile].
  Future<EvidenceFile> deleteRow(
    _is.DatabaseSession session,
    EvidenceFile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EvidenceFile>(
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
  Future<List<EvidenceFile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EvidenceFileTable> where,
    _is.OrderByBuilder<EvidenceFileTable>? orderBy,
    _is.OrderByListBuilder<EvidenceFileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<EvidenceFile>(
      where: where(EvidenceFile.t),
      orderBy: orderBy?.call(EvidenceFile.t),
      orderByList: orderByList?.call(EvidenceFile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<EvidenceFileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<EvidenceFile>(
      where: where?.call(EvidenceFile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EvidenceFile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<EvidenceFileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EvidenceFile>(
      where: where(EvidenceFile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
