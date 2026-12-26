import 'package:drift/drift.dart';

class Conversions extends Table {
  IntColumn get id => integer().autoIncrement()();
  RealColumn get amount => real()();
  TextColumn get fromCurrency => text()();
  TextColumn get toCurrency => text()();
  RealColumn get result => real()();
  DateTimeColumn get date => dateTime()();
}
