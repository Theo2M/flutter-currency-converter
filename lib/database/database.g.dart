// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ConversionsTable extends Conversions
    with TableInfo<$ConversionsTable, Conversion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConversionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromCurrencyMeta = const VerificationMeta(
    'fromCurrency',
  );
  @override
  late final GeneratedColumn<String> fromCurrency = GeneratedColumn<String>(
    'from_currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toCurrencyMeta = const VerificationMeta(
    'toCurrency',
  );
  @override
  late final GeneratedColumn<String> toCurrency = GeneratedColumn<String>(
    'to_currency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resultMeta = const VerificationMeta('result');
  @override
  late final GeneratedColumn<double> result = GeneratedColumn<double>(
    'result',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    amount,
    fromCurrency,
    toCurrency,
    result,
    date,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'conversions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Conversion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('from_currency')) {
      context.handle(
        _fromCurrencyMeta,
        fromCurrency.isAcceptableOrUnknown(
          data['from_currency']!,
          _fromCurrencyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fromCurrencyMeta);
    }
    if (data.containsKey('to_currency')) {
      context.handle(
        _toCurrencyMeta,
        toCurrency.isAcceptableOrUnknown(data['to_currency']!, _toCurrencyMeta),
      );
    } else if (isInserting) {
      context.missing(_toCurrencyMeta);
    }
    if (data.containsKey('result')) {
      context.handle(
        _resultMeta,
        result.isAcceptableOrUnknown(data['result']!, _resultMeta),
      );
    } else if (isInserting) {
      context.missing(_resultMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Conversion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Conversion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      fromCurrency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_currency'],
      )!,
      toCurrency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_currency'],
      )!,
      result: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}result'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
    );
  }

  @override
  $ConversionsTable createAlias(String alias) {
    return $ConversionsTable(attachedDatabase, alias);
  }
}

class Conversion extends DataClass implements Insertable<Conversion> {
  final int id;
  final double amount;
  final String fromCurrency;
  final String toCurrency;
  final double result;
  final DateTime date;
  const Conversion({
    required this.id,
    required this.amount,
    required this.fromCurrency,
    required this.toCurrency,
    required this.result,
    required this.date,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['amount'] = Variable<double>(amount);
    map['from_currency'] = Variable<String>(fromCurrency);
    map['to_currency'] = Variable<String>(toCurrency);
    map['result'] = Variable<double>(result);
    map['date'] = Variable<DateTime>(date);
    return map;
  }

  ConversionsCompanion toCompanion(bool nullToAbsent) {
    return ConversionsCompanion(
      id: Value(id),
      amount: Value(amount),
      fromCurrency: Value(fromCurrency),
      toCurrency: Value(toCurrency),
      result: Value(result),
      date: Value(date),
    );
  }

  factory Conversion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Conversion(
      id: serializer.fromJson<int>(json['id']),
      amount: serializer.fromJson<double>(json['amount']),
      fromCurrency: serializer.fromJson<String>(json['fromCurrency']),
      toCurrency: serializer.fromJson<String>(json['toCurrency']),
      result: serializer.fromJson<double>(json['result']),
      date: serializer.fromJson<DateTime>(json['date']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'amount': serializer.toJson<double>(amount),
      'fromCurrency': serializer.toJson<String>(fromCurrency),
      'toCurrency': serializer.toJson<String>(toCurrency),
      'result': serializer.toJson<double>(result),
      'date': serializer.toJson<DateTime>(date),
    };
  }

  Conversion copyWith({
    int? id,
    double? amount,
    String? fromCurrency,
    String? toCurrency,
    double? result,
    DateTime? date,
  }) => Conversion(
    id: id ?? this.id,
    amount: amount ?? this.amount,
    fromCurrency: fromCurrency ?? this.fromCurrency,
    toCurrency: toCurrency ?? this.toCurrency,
    result: result ?? this.result,
    date: date ?? this.date,
  );
  Conversion copyWithCompanion(ConversionsCompanion data) {
    return Conversion(
      id: data.id.present ? data.id.value : this.id,
      amount: data.amount.present ? data.amount.value : this.amount,
      fromCurrency: data.fromCurrency.present
          ? data.fromCurrency.value
          : this.fromCurrency,
      toCurrency: data.toCurrency.present
          ? data.toCurrency.value
          : this.toCurrency,
      result: data.result.present ? data.result.value : this.result,
      date: data.date.present ? data.date.value : this.date,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Conversion(')
          ..write('id: $id, ')
          ..write('amount: $amount, ')
          ..write('fromCurrency: $fromCurrency, ')
          ..write('toCurrency: $toCurrency, ')
          ..write('result: $result, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, amount, fromCurrency, toCurrency, result, date);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Conversion &&
          other.id == this.id &&
          other.amount == this.amount &&
          other.fromCurrency == this.fromCurrency &&
          other.toCurrency == this.toCurrency &&
          other.result == this.result &&
          other.date == this.date);
}

class ConversionsCompanion extends UpdateCompanion<Conversion> {
  final Value<int> id;
  final Value<double> amount;
  final Value<String> fromCurrency;
  final Value<String> toCurrency;
  final Value<double> result;
  final Value<DateTime> date;
  const ConversionsCompanion({
    this.id = const Value.absent(),
    this.amount = const Value.absent(),
    this.fromCurrency = const Value.absent(),
    this.toCurrency = const Value.absent(),
    this.result = const Value.absent(),
    this.date = const Value.absent(),
  });
  ConversionsCompanion.insert({
    this.id = const Value.absent(),
    required double amount,
    required String fromCurrency,
    required String toCurrency,
    required double result,
    required DateTime date,
  }) : amount = Value(amount),
       fromCurrency = Value(fromCurrency),
       toCurrency = Value(toCurrency),
       result = Value(result),
       date = Value(date);
  static Insertable<Conversion> custom({
    Expression<int>? id,
    Expression<double>? amount,
    Expression<String>? fromCurrency,
    Expression<String>? toCurrency,
    Expression<double>? result,
    Expression<DateTime>? date,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (amount != null) 'amount': amount,
      if (fromCurrency != null) 'from_currency': fromCurrency,
      if (toCurrency != null) 'to_currency': toCurrency,
      if (result != null) 'result': result,
      if (date != null) 'date': date,
    });
  }

  ConversionsCompanion copyWith({
    Value<int>? id,
    Value<double>? amount,
    Value<String>? fromCurrency,
    Value<String>? toCurrency,
    Value<double>? result,
    Value<DateTime>? date,
  }) {
    return ConversionsCompanion(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      fromCurrency: fromCurrency ?? this.fromCurrency,
      toCurrency: toCurrency ?? this.toCurrency,
      result: result ?? this.result,
      date: date ?? this.date,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (fromCurrency.present) {
      map['from_currency'] = Variable<String>(fromCurrency.value);
    }
    if (toCurrency.present) {
      map['to_currency'] = Variable<String>(toCurrency.value);
    }
    if (result.present) {
      map['result'] = Variable<double>(result.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConversionsCompanion(')
          ..write('id: $id, ')
          ..write('amount: $amount, ')
          ..write('fromCurrency: $fromCurrency, ')
          ..write('toCurrency: $toCurrency, ')
          ..write('result: $result, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }
}

abstract class _$SharedDatabase extends GeneratedDatabase {
  _$SharedDatabase(QueryExecutor e) : super(e);
  $SharedDatabaseManager get managers => $SharedDatabaseManager(this);
  late final $ConversionsTable conversions = $ConversionsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [conversions];
}

typedef $$ConversionsTableCreateCompanionBuilder =
    ConversionsCompanion Function({
      Value<int> id,
      required double amount,
      required String fromCurrency,
      required String toCurrency,
      required double result,
      required DateTime date,
    });
typedef $$ConversionsTableUpdateCompanionBuilder =
    ConversionsCompanion Function({
      Value<int> id,
      Value<double> amount,
      Value<String> fromCurrency,
      Value<String> toCurrency,
      Value<double> result,
      Value<DateTime> date,
    });

class $$ConversionsTableFilterComposer
    extends Composer<_$SharedDatabase, $ConversionsTable> {
  $$ConversionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromCurrency => $composableBuilder(
    column: $table.fromCurrency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toCurrency => $composableBuilder(
    column: $table.toCurrency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConversionsTableOrderingComposer
    extends Composer<_$SharedDatabase, $ConversionsTable> {
  $$ConversionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromCurrency => $composableBuilder(
    column: $table.fromCurrency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toCurrency => $composableBuilder(
    column: $table.toCurrency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConversionsTableAnnotationComposer
    extends Composer<_$SharedDatabase, $ConversionsTable> {
  $$ConversionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get fromCurrency => $composableBuilder(
    column: $table.fromCurrency,
    builder: (column) => column,
  );

  GeneratedColumn<String> get toCurrency => $composableBuilder(
    column: $table.toCurrency,
    builder: (column) => column,
  );

  GeneratedColumn<double> get result =>
      $composableBuilder(column: $table.result, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);
}

class $$ConversionsTableTableManager
    extends
        RootTableManager<
          _$SharedDatabase,
          $ConversionsTable,
          Conversion,
          $$ConversionsTableFilterComposer,
          $$ConversionsTableOrderingComposer,
          $$ConversionsTableAnnotationComposer,
          $$ConversionsTableCreateCompanionBuilder,
          $$ConversionsTableUpdateCompanionBuilder,
          (
            Conversion,
            BaseReferences<_$SharedDatabase, $ConversionsTable, Conversion>,
          ),
          Conversion,
          PrefetchHooks Function()
        > {
  $$ConversionsTableTableManager(_$SharedDatabase db, $ConversionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConversionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConversionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConversionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> fromCurrency = const Value.absent(),
                Value<String> toCurrency = const Value.absent(),
                Value<double> result = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
              }) => ConversionsCompanion(
                id: id,
                amount: amount,
                fromCurrency: fromCurrency,
                toCurrency: toCurrency,
                result: result,
                date: date,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required double amount,
                required String fromCurrency,
                required String toCurrency,
                required double result,
                required DateTime date,
              }) => ConversionsCompanion.insert(
                id: id,
                amount: amount,
                fromCurrency: fromCurrency,
                toCurrency: toCurrency,
                result: result,
                date: date,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConversionsTableProcessedTableManager =
    ProcessedTableManager<
      _$SharedDatabase,
      $ConversionsTable,
      Conversion,
      $$ConversionsTableFilterComposer,
      $$ConversionsTableOrderingComposer,
      $$ConversionsTableAnnotationComposer,
      $$ConversionsTableCreateCompanionBuilder,
      $$ConversionsTableUpdateCompanionBuilder,
      (
        Conversion,
        BaseReferences<_$SharedDatabase, $ConversionsTable, Conversion>,
      ),
      Conversion,
      PrefetchHooks Function()
    >;

class $SharedDatabaseManager {
  final _$SharedDatabase _db;
  $SharedDatabaseManager(this._db);
  $$ConversionsTableTableManager get conversions =>
      $$ConversionsTableTableManager(_db, _db.conversions);
}
