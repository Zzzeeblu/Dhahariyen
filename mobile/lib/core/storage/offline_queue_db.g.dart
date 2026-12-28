// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offline_queue_db.dart';

// ignore_for_file: type=lint
class $PendingOrdersTable extends PendingOrders
    with TableInfo<$PendingOrdersTable, PendingOrder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingOrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _clientOrderUuidMeta = const VerificationMeta(
    'clientOrderUuid',
  );
  @override
  late final GeneratedColumn<String> clientOrderUuid = GeneratedColumn<String>(
    'client_order_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estimatedTotalMeta = const VerificationMeta(
    'estimatedTotal',
  );
  @override
  late final GeneratedColumn<double> estimatedTotal = GeneratedColumn<double>(
    'estimated_total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _orderChannelMeta = const VerificationMeta(
    'orderChannel',
  );
  @override
  late final GeneratedColumn<String> orderChannel = GeneratedColumn<String>(
    'order_channel',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fulfillmentMethodMeta = const VerificationMeta(
    'fulfillmentMethod',
  );
  @override
  late final GeneratedColumn<String> fulfillmentMethod =
      GeneratedColumn<String>(
        'fulfillment_method',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _summaryTextMeta = const VerificationMeta(
    'summaryText',
  );
  @override
  late final GeneratedColumn<String> summaryText = GeneratedColumn<String>(
    'summary_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    clientOrderUuid,
    payloadJson,
    estimatedTotal,
    orderChannel,
    fulfillmentMethod,
    summaryText,
    createdAt,
    lastError,
    retryCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingOrder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('client_order_uuid')) {
      context.handle(
        _clientOrderUuidMeta,
        clientOrderUuid.isAcceptableOrUnknown(
          data['client_order_uuid']!,
          _clientOrderUuidMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clientOrderUuidMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('estimated_total')) {
      context.handle(
        _estimatedTotalMeta,
        estimatedTotal.isAcceptableOrUnknown(
          data['estimated_total']!,
          _estimatedTotalMeta,
        ),
      );
    }
    if (data.containsKey('order_channel')) {
      context.handle(
        _orderChannelMeta,
        orderChannel.isAcceptableOrUnknown(
          data['order_channel']!,
          _orderChannelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_orderChannelMeta);
    }
    if (data.containsKey('fulfillment_method')) {
      context.handle(
        _fulfillmentMethodMeta,
        fulfillmentMethod.isAcceptableOrUnknown(
          data['fulfillment_method']!,
          _fulfillmentMethodMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fulfillmentMethodMeta);
    }
    if (data.containsKey('summary_text')) {
      context.handle(
        _summaryTextMeta,
        summaryText.isAcceptableOrUnknown(
          data['summary_text']!,
          _summaryTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_summaryTextMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {clientOrderUuid};
  @override
  PendingOrder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingOrder(
      clientOrderUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_order_uuid'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      estimatedTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}estimated_total'],
      )!,
      orderChannel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_channel'],
      )!,
      fulfillmentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fulfillment_method'],
      )!,
      summaryText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary_text'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
    );
  }

  @override
  $PendingOrdersTable createAlias(String alias) {
    return $PendingOrdersTable(attachedDatabase, alias);
  }
}

class PendingOrder extends DataClass implements Insertable<PendingOrder> {
  final String clientOrderUuid;
  final String payloadJson;
  final double estimatedTotal;
  final String orderChannel;
  final String fulfillmentMethod;
  final String summaryText;
  final DateTime createdAt;
  final String? lastError;
  final int retryCount;
  const PendingOrder({
    required this.clientOrderUuid,
    required this.payloadJson,
    required this.estimatedTotal,
    required this.orderChannel,
    required this.fulfillmentMethod,
    required this.summaryText,
    required this.createdAt,
    this.lastError,
    required this.retryCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['client_order_uuid'] = Variable<String>(clientOrderUuid);
    map['payload_json'] = Variable<String>(payloadJson);
    map['estimated_total'] = Variable<double>(estimatedTotal);
    map['order_channel'] = Variable<String>(orderChannel);
    map['fulfillment_method'] = Variable<String>(fulfillmentMethod);
    map['summary_text'] = Variable<String>(summaryText);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['retry_count'] = Variable<int>(retryCount);
    return map;
  }

  PendingOrdersCompanion toCompanion(bool nullToAbsent) {
    return PendingOrdersCompanion(
      clientOrderUuid: Value(clientOrderUuid),
      payloadJson: Value(payloadJson),
      estimatedTotal: Value(estimatedTotal),
      orderChannel: Value(orderChannel),
      fulfillmentMethod: Value(fulfillmentMethod),
      summaryText: Value(summaryText),
      createdAt: Value(createdAt),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      retryCount: Value(retryCount),
    );
  }

  factory PendingOrder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingOrder(
      clientOrderUuid: serializer.fromJson<String>(json['clientOrderUuid']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      estimatedTotal: serializer.fromJson<double>(json['estimatedTotal']),
      orderChannel: serializer.fromJson<String>(json['orderChannel']),
      fulfillmentMethod: serializer.fromJson<String>(json['fulfillmentMethod']),
      summaryText: serializer.fromJson<String>(json['summaryText']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'clientOrderUuid': serializer.toJson<String>(clientOrderUuid),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'estimatedTotal': serializer.toJson<double>(estimatedTotal),
      'orderChannel': serializer.toJson<String>(orderChannel),
      'fulfillmentMethod': serializer.toJson<String>(fulfillmentMethod),
      'summaryText': serializer.toJson<String>(summaryText),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'lastError': serializer.toJson<String?>(lastError),
      'retryCount': serializer.toJson<int>(retryCount),
    };
  }

  PendingOrder copyWith({
    String? clientOrderUuid,
    String? payloadJson,
    double? estimatedTotal,
    String? orderChannel,
    String? fulfillmentMethod,
    String? summaryText,
    DateTime? createdAt,
    Value<String?> lastError = const Value.absent(),
    int? retryCount,
  }) => PendingOrder(
    clientOrderUuid: clientOrderUuid ?? this.clientOrderUuid,
    payloadJson: payloadJson ?? this.payloadJson,
    estimatedTotal: estimatedTotal ?? this.estimatedTotal,
    orderChannel: orderChannel ?? this.orderChannel,
    fulfillmentMethod: fulfillmentMethod ?? this.fulfillmentMethod,
    summaryText: summaryText ?? this.summaryText,
    createdAt: createdAt ?? this.createdAt,
    lastError: lastError.present ? lastError.value : this.lastError,
    retryCount: retryCount ?? this.retryCount,
  );
  PendingOrder copyWithCompanion(PendingOrdersCompanion data) {
    return PendingOrder(
      clientOrderUuid: data.clientOrderUuid.present
          ? data.clientOrderUuid.value
          : this.clientOrderUuid,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      estimatedTotal: data.estimatedTotal.present
          ? data.estimatedTotal.value
          : this.estimatedTotal,
      orderChannel: data.orderChannel.present
          ? data.orderChannel.value
          : this.orderChannel,
      fulfillmentMethod: data.fulfillmentMethod.present
          ? data.fulfillmentMethod.value
          : this.fulfillmentMethod,
      summaryText: data.summaryText.present
          ? data.summaryText.value
          : this.summaryText,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingOrder(')
          ..write('clientOrderUuid: $clientOrderUuid, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('estimatedTotal: $estimatedTotal, ')
          ..write('orderChannel: $orderChannel, ')
          ..write('fulfillmentMethod: $fulfillmentMethod, ')
          ..write('summaryText: $summaryText, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastError: $lastError, ')
          ..write('retryCount: $retryCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    clientOrderUuid,
    payloadJson,
    estimatedTotal,
    orderChannel,
    fulfillmentMethod,
    summaryText,
    createdAt,
    lastError,
    retryCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingOrder &&
          other.clientOrderUuid == this.clientOrderUuid &&
          other.payloadJson == this.payloadJson &&
          other.estimatedTotal == this.estimatedTotal &&
          other.orderChannel == this.orderChannel &&
          other.fulfillmentMethod == this.fulfillmentMethod &&
          other.summaryText == this.summaryText &&
          other.createdAt == this.createdAt &&
          other.lastError == this.lastError &&
          other.retryCount == this.retryCount);
}

class PendingOrdersCompanion extends UpdateCompanion<PendingOrder> {
  final Value<String> clientOrderUuid;
  final Value<String> payloadJson;
  final Value<double> estimatedTotal;
  final Value<String> orderChannel;
  final Value<String> fulfillmentMethod;
  final Value<String> summaryText;
  final Value<DateTime> createdAt;
  final Value<String?> lastError;
  final Value<int> retryCount;
  final Value<int> rowid;
  const PendingOrdersCompanion({
    this.clientOrderUuid = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.estimatedTotal = const Value.absent(),
    this.orderChannel = const Value.absent(),
    this.fulfillmentMethod = const Value.absent(),
    this.summaryText = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingOrdersCompanion.insert({
    required String clientOrderUuid,
    required String payloadJson,
    this.estimatedTotal = const Value.absent(),
    required String orderChannel,
    required String fulfillmentMethod,
    required String summaryText,
    this.createdAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : clientOrderUuid = Value(clientOrderUuid),
       payloadJson = Value(payloadJson),
       orderChannel = Value(orderChannel),
       fulfillmentMethod = Value(fulfillmentMethod),
       summaryText = Value(summaryText);
  static Insertable<PendingOrder> custom({
    Expression<String>? clientOrderUuid,
    Expression<String>? payloadJson,
    Expression<double>? estimatedTotal,
    Expression<String>? orderChannel,
    Expression<String>? fulfillmentMethod,
    Expression<String>? summaryText,
    Expression<DateTime>? createdAt,
    Expression<String>? lastError,
    Expression<int>? retryCount,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (clientOrderUuid != null) 'client_order_uuid': clientOrderUuid,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (estimatedTotal != null) 'estimated_total': estimatedTotal,
      if (orderChannel != null) 'order_channel': orderChannel,
      if (fulfillmentMethod != null) 'fulfillment_method': fulfillmentMethod,
      if (summaryText != null) 'summary_text': summaryText,
      if (createdAt != null) 'created_at': createdAt,
      if (lastError != null) 'last_error': lastError,
      if (retryCount != null) 'retry_count': retryCount,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingOrdersCompanion copyWith({
    Value<String>? clientOrderUuid,
    Value<String>? payloadJson,
    Value<double>? estimatedTotal,
    Value<String>? orderChannel,
    Value<String>? fulfillmentMethod,
    Value<String>? summaryText,
    Value<DateTime>? createdAt,
    Value<String?>? lastError,
    Value<int>? retryCount,
    Value<int>? rowid,
  }) {
    return PendingOrdersCompanion(
      clientOrderUuid: clientOrderUuid ?? this.clientOrderUuid,
      payloadJson: payloadJson ?? this.payloadJson,
      estimatedTotal: estimatedTotal ?? this.estimatedTotal,
      orderChannel: orderChannel ?? this.orderChannel,
      fulfillmentMethod: fulfillmentMethod ?? this.fulfillmentMethod,
      summaryText: summaryText ?? this.summaryText,
      createdAt: createdAt ?? this.createdAt,
      lastError: lastError ?? this.lastError,
      retryCount: retryCount ?? this.retryCount,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (clientOrderUuid.present) {
      map['client_order_uuid'] = Variable<String>(clientOrderUuid.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (estimatedTotal.present) {
      map['estimated_total'] = Variable<double>(estimatedTotal.value);
    }
    if (orderChannel.present) {
      map['order_channel'] = Variable<String>(orderChannel.value);
    }
    if (fulfillmentMethod.present) {
      map['fulfillment_method'] = Variable<String>(fulfillmentMethod.value);
    }
    if (summaryText.present) {
      map['summary_text'] = Variable<String>(summaryText.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingOrdersCompanion(')
          ..write('clientOrderUuid: $clientOrderUuid, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('estimatedTotal: $estimatedTotal, ')
          ..write('orderChannel: $orderChannel, ')
          ..write('fulfillmentMethod: $fulfillmentMethod, ')
          ..write('summaryText: $summaryText, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastError: $lastError, ')
          ..write('retryCount: $retryCount, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$OfflineQueueDb extends GeneratedDatabase {
  _$OfflineQueueDb(QueryExecutor e) : super(e);
  $OfflineQueueDbManager get managers => $OfflineQueueDbManager(this);
  late final $PendingOrdersTable pendingOrders = $PendingOrdersTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [pendingOrders];
}

typedef $$PendingOrdersTableCreateCompanionBuilder =
    PendingOrdersCompanion Function({
      required String clientOrderUuid,
      required String payloadJson,
      Value<double> estimatedTotal,
      required String orderChannel,
      required String fulfillmentMethod,
      required String summaryText,
      Value<DateTime> createdAt,
      Value<String?> lastError,
      Value<int> retryCount,
      Value<int> rowid,
    });
typedef $$PendingOrdersTableUpdateCompanionBuilder =
    PendingOrdersCompanion Function({
      Value<String> clientOrderUuid,
      Value<String> payloadJson,
      Value<double> estimatedTotal,
      Value<String> orderChannel,
      Value<String> fulfillmentMethod,
      Value<String> summaryText,
      Value<DateTime> createdAt,
      Value<String?> lastError,
      Value<int> retryCount,
      Value<int> rowid,
    });

class $$PendingOrdersTableFilterComposer
    extends Composer<_$OfflineQueueDb, $PendingOrdersTable> {
  $$PendingOrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get clientOrderUuid => $composableBuilder(
    column: $table.clientOrderUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get estimatedTotal => $composableBuilder(
    column: $table.estimatedTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orderChannel => $composableBuilder(
    column: $table.orderChannel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fulfillmentMethod => $composableBuilder(
    column: $table.fulfillmentMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summaryText => $composableBuilder(
    column: $table.summaryText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PendingOrdersTableOrderingComposer
    extends Composer<_$OfflineQueueDb, $PendingOrdersTable> {
  $$PendingOrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get clientOrderUuid => $composableBuilder(
    column: $table.clientOrderUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get estimatedTotal => $composableBuilder(
    column: $table.estimatedTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orderChannel => $composableBuilder(
    column: $table.orderChannel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fulfillmentMethod => $composableBuilder(
    column: $table.fulfillmentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summaryText => $composableBuilder(
    column: $table.summaryText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingOrdersTableAnnotationComposer
    extends Composer<_$OfflineQueueDb, $PendingOrdersTable> {
  $$PendingOrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get clientOrderUuid => $composableBuilder(
    column: $table.clientOrderUuid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<double> get estimatedTotal => $composableBuilder(
    column: $table.estimatedTotal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get orderChannel => $composableBuilder(
    column: $table.orderChannel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fulfillmentMethod => $composableBuilder(
    column: $table.fulfillmentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get summaryText => $composableBuilder(
    column: $table.summaryText,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );
}

class $$PendingOrdersTableTableManager
    extends
        RootTableManager<
          _$OfflineQueueDb,
          $PendingOrdersTable,
          PendingOrder,
          $$PendingOrdersTableFilterComposer,
          $$PendingOrdersTableOrderingComposer,
          $$PendingOrdersTableAnnotationComposer,
          $$PendingOrdersTableCreateCompanionBuilder,
          $$PendingOrdersTableUpdateCompanionBuilder,
          (
            PendingOrder,
            BaseReferences<_$OfflineQueueDb, $PendingOrdersTable, PendingOrder>,
          ),
          PendingOrder,
          PrefetchHooks Function()
        > {
  $$PendingOrdersTableTableManager(
    _$OfflineQueueDb db,
    $PendingOrdersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingOrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingOrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PendingOrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> clientOrderUuid = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<double> estimatedTotal = const Value.absent(),
                Value<String> orderChannel = const Value.absent(),
                Value<String> fulfillmentMethod = const Value.absent(),
                Value<String> summaryText = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingOrdersCompanion(
                clientOrderUuid: clientOrderUuid,
                payloadJson: payloadJson,
                estimatedTotal: estimatedTotal,
                orderChannel: orderChannel,
                fulfillmentMethod: fulfillmentMethod,
                summaryText: summaryText,
                createdAt: createdAt,
                lastError: lastError,
                retryCount: retryCount,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String clientOrderUuid,
                required String payloadJson,
                Value<double> estimatedTotal = const Value.absent(),
                required String orderChannel,
                required String fulfillmentMethod,
                required String summaryText,
                Value<DateTime> createdAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingOrdersCompanion.insert(
                clientOrderUuid: clientOrderUuid,
                payloadJson: payloadJson,
                estimatedTotal: estimatedTotal,
                orderChannel: orderChannel,
                fulfillmentMethod: fulfillmentMethod,
                summaryText: summaryText,
                createdAt: createdAt,
                lastError: lastError,
                retryCount: retryCount,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingOrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$OfflineQueueDb,
      $PendingOrdersTable,
      PendingOrder,
      $$PendingOrdersTableFilterComposer,
      $$PendingOrdersTableOrderingComposer,
      $$PendingOrdersTableAnnotationComposer,
      $$PendingOrdersTableCreateCompanionBuilder,
      $$PendingOrdersTableUpdateCompanionBuilder,
      (
        PendingOrder,
        BaseReferences<_$OfflineQueueDb, $PendingOrdersTable, PendingOrder>,
      ),
      PendingOrder,
      PrefetchHooks Function()
    >;

class $OfflineQueueDbManager {
  final _$OfflineQueueDb _db;
  $OfflineQueueDbManager(this._db);
  $$PendingOrdersTableTableManager get pendingOrders =>
      $$PendingOrdersTableTableManager(_db, _db.pendingOrders);
}
