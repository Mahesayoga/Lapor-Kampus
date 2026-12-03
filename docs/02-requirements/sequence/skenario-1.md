# Sequence Diagram Skenario 1: Kirim Laporan Kerusakan Sukses

**Topik:** LaporFasilitas  
**Skenario:** Happy path pelapor berhasil mengirim satu laporan kerusakan fasilitas lengkap dengan foto dan koordinat GPS  
**Requirement:** FR-01, FR-02

```mermaid
sequenceDiagram
    actor U as Civitas Akademika
    participant S as CreateReportScreen
    participant P as ReportProvider
    participant R as ReportRepository
    participant L as LocationService

    Note over U,L: Skenario 1 — Kirim Laporan Kerusakan Sukses
    U ->> S: pilih foto, ambil lokasi, isi kategori & deskripsi, ketuk Kirim
    S ->> L: getCurrentLocation()
    activate L
    L -->> S: LocationPoint (latitude, longitude)
    deactivate L
    S ->> S: validasi input form & lokasi
    alt input valid (foto, lokasi, kategori, deskripsi terisi)
        S ->> P: submitReport(report)
        activate P
        P ->> R: add(report)
        R -->> P: Future~void~ resolved
        P ->> P: notifyListeners()
        deactivate P
        P -->> S: Consumer rebuild
        S -->> U: SnackBar "Laporan kerusakan berhasil dikirim" & kembali ke daftar
    else input tidak valid
        S -->> U: tampilkan pesan error pada field yang belum lengkap
    end
    ```
    ## Analisis Relasi Diagram ke Kode

| Pesan dalam Diagram | Method Dart yang Akan Dibuat | File |
| :--- | :--- | :--- |
| `S ->> L: getCurrentLocation()` | `LocationService.getCurrentLocation()` | `lib/services/location_service.dart` |
| `S ->> P: submitReport(report)` | `ReportProvider.submitReport()` | `lib/providers/report_provider.dart` |
| `P ->> R: add(report)` | `ReportRepository.add()` | `lib/repositories/report_repository.dart` |
| `P ->> P: notifyListeners()` | Dipanggil setelah mutasi data laporan | `lib/providers/report_provider.dart` |
