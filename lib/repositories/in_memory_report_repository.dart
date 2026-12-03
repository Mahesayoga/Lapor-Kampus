// lib/repositories/in_memory_report_repository.dart
import 'report_repository.dart';
import '../models/report.dart';

class InMemoryReportRepository implements ReportRepository {
  final _items = <String, Report>{};

  @override
  Future<List<Report>> getAll() async => _items.values.toList();

  @override
  Future<void> add(Report report) async {
    _items[report.id] = report;
  }

  @override
  Future<void> update(Report report) async {
    _items[report.id] = report;
  }

  @override
  Future<void> remove(String id) async {
    _items.remove(id);
  }

  @override
  Future<void> clear() async {
    _items.clear();
  }
}
