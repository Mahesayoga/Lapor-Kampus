import '../models/report.dart';

/// Kontrak akses data laporan fasilitas.
/// Jangan import Firebase, package UI, atau storage spesifik di lapisan kontrak.
abstract class ReportRepository {
  Future<List<Report>> getAll();
  Future<void> add(Report report);
  Future<void> update(Report report);
  Future<void> remove(String id);
  Future<void> clear(); // PRV-03: hak penghapusan
}
