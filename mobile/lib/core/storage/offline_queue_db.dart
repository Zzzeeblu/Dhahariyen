import 'dart:convert';

import 'package:drift/drift.dart';

import 'db_connection.dart';

part 'offline_queue_db.g.dart';

class PendingOrders extends Table {
  TextColumn get clientOrderUuid => text()();
  TextColumn get payloadJson => text()();
  RealColumn get estimatedTotal => real().withDefault(const Constant(0))();
  TextColumn get orderChannel => text()();
  TextColumn get fulfillmentMethod => text()();
  TextColumn get summaryText => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get lastError => text().nullable()();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {clientOrderUuid};
}

@DriftDatabase(tables: [PendingOrders])
class OfflineQueueDb extends _$OfflineQueueDb {
  OfflineQueueDb([QueryExecutor? executor]) : super(executor ?? openOfflineConnection());

  @override
  int get schemaVersion => 1;

  Future<void> enqueueOrder({
    required String clientOrderUuid,
    required Map<String, dynamic> payload,
    required double estimatedTotal,
    required String orderChannel,
    required String fulfillmentMethod,
    required String summaryText,
    String? lastError,
  }) async {
    await into(pendingOrders).insertOnConflictUpdate(
      PendingOrdersCompanion.insert(
        clientOrderUuid: clientOrderUuid,
        payloadJson: jsonEncode(payload),
        estimatedTotal: Value(estimatedTotal),
        orderChannel: orderChannel,
        fulfillmentMethod: fulfillmentMethod,
        summaryText: summaryText,
        lastError: Value(lastError),
      ),
    );
  }

  Stream<List<PendingOrder>> watchAllPending() {
    return (select(pendingOrders)..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();
  }

  Future<List<PendingOrder>> getAllPending() {
    return (select(pendingOrders)..orderBy([(t) => OrderingTerm.asc(t.createdAt)])).get();
  }

  Future<void> markError(String uuid, String error) async {
    final existing = await (select(pendingOrders)..where((t) => t.clientOrderUuid.equals(uuid))).getSingleOrNull();
    if (existing == null) return;
    await (update(pendingOrders)..where((t) => t.clientOrderUuid.equals(uuid))).write(
      PendingOrdersCompanion(
        lastError: Value(error),
        retryCount: Value(existing.retryCount + 1),
      ),
    );
  }

  Future<void> removeByUuid(String uuid) async {
    await (delete(pendingOrders)..where((t) => t.clientOrderUuid.equals(uuid))).go();
  }
}
