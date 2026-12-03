# Sequence Diagram Skenario 2: Tarik Laporan / Hapus Data (PRV-03)

**Topik:** LaporFasilitas  
**Skenario:** Skenario kritis privasi saat pelapor menarik laporan atau menghapus data laporan dari perangkat  
**Requirement:** PRV-03

```mermaid
sequenceDiagram
    actor U as Civitas Akademika
    participant S as ReportDetailScreen
    participant D as ConfirmDialog
    participant P as ReportProvider
    participant R as ReportRepository
    participant ST as StorageService

    Note over U,ST: Skenario 2 — Tarik Laporan / Hapus Data (PRV-03)
    U ->> S: ketuk "Tarik Laporan / Hapus Data"
    S ->> D: showDialog(context)
    D -->> U: "Data laporan akan dihapus permanen. Lanjutkan?"
    alt pengguna konfirmasi (ketuk Hapus)
        D ->> P: removeReport(reportId)
        activate P
        P ->> R: remove(reportId)
        R -->> P: Future~void~ resolved
        P ->> ST: clearSensitiveCache()
        Note right of ST: PRV-03: pastikan data terhapus permanen dari penyimpanan lokal
        ST -->> P: Future~void~ resolved
        P ->> P: notifyListeners()
        deactivate P
        P -->> S: rebuild daftar/detail laporan
        S -->> U: SnackBar "Data berhasil dihapus"
    else pengguna batal (ketuk Batal)
        D ->> S: Navigator.pop()
        S -->> U: data laporan tetap tersimpan tanpa perubahan
    end
    ```

    ## Analisis Relasi Diagram ke Kode

| Pesan dalam Diagram | Method Dart yang Akan Dibuat | File |
| :--- | :--- | :--- |
| `D ->> P: removeReport(reportId)` | `ReportProvider.removeReport()` | `lib/providers/report_provider.dart` |
| `P ->> R: remove(reportId)` | `ReportRepository.remove()` | `lib/repositories/report_repository.dart` |
| `P ->> ST: clearSensitiveCache()` | `StorageService.clearSensitiveCache()` | `lib/services/storage_service.dart` |
| `P ->> P: notifyListeners()` | Dipanggil setelah penghapusan data | `lib/providers/report_provider.dart` |