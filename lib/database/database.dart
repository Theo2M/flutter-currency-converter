import 'package:drift/drift.dart';

import 'tables.dart';

part 'database.g.dart'; // Fichier généré

@DriftDatabase(tables: [Conversions])
class SharedDatabase extends _$SharedDatabase {
  SharedDatabase(QueryExecutor executor) : super(executor);
  @override
  int get schemaVersion => 1;

  // Ajoute une conversion à l'historique
  Future<int> addConversion(ConversionsCompanion conversion) async {
    return await into(conversions).insert(conversion);
  }

  // Récupère tout l'historique (trié par date décroissante)
  Future<List<Conversion>> getAllConversions() async {
    final query = select(conversions)
      ..orderBy([
        (t) => OrderingTerm(expression: t.date, mode: OrderingMode.desc),
      ]);
    return await query.get();
  }

  // Récupère les conversions pour une devise source spécifique
  Future<List<Conversion>> getConversionsBySourceCurrency(
    String currency,
  ) async {
    final query = select(conversions)
      ..where((t) => t.fromCurrency.equals(currency))
      ..orderBy([(t) => OrderingTerm(expression: t.date)]);
    return await query.get();
  }

  // Supprime une conversion (par ID)
  Future<int> deleteConversion(int id) async {
    return await (delete(conversions)..where((t) => t.id.equals(id))).go();
  }

  // Supprime TOUT l'historique (attention !)
  Future<void> clearHistory() async {
    await delete(conversions).go();
  }
}
