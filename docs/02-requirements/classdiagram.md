# Class Diagram — LaporFasilitas

**Versi:** 1.0  
**Terakhir diperbarui:** 2026-12-03  
**Kelompok:** Kelompok MAX (Mahesa Yoga - 2300016149, Bintang Raif Fauzan - 2300016043)

## Diagram Kelas (Mermaid)

```mermaid
classDiagram
    class Report {
        +String id
        +ReporterType tipePelapor
        +String? pelaporId
        +String kategori
        +String lokasiGedung
        +String deskripsi
        +String photoPath
        +LocationPoint? koordinat
        +ReportStatus status
        +DateTime dibuat
        +fromJson(Map) Report$
        +toJson() Map
    }

    class LocationPoint {
        +double latitude
        +double longitude
        +double? accuracy
        +toJson() Map
    }

    class ReporterType {
        <<enumeration>>
        ANONIM
        TERIDENTIFIKASI
    }

    class ReportStatus {
        <<enumeration>>
        SUBMITTED
        IN_REVIEW
        RESOLVED
        ARCHIVED
    }

    class ReportRepository {
        <<interface>>
        +getAll() Future~List~Report~~
        +add(Report) Future~void~
        +update(Report) Future~void~
        +remove(String) Future~void~
        +clear() Future~void~
    }

    class ReportProvider {
        -ReportRepository _repo
        -List~Report~ _reports
        +List~Report~ reports
        +submitReport(Report) Future~void~
        +updateStatus(String, ReportStatus) Future~void~
        +removeReport(String) Future~void~
        +clearAll() Future~void~
        +notifyListeners() void
    }

    Report "1" o-- "0..1" LocationPoint : memiliki lokasi GPS
    Report "1" --> "1" ReporterType : menggunakan tipe
    Report "1" --> "1" ReportStatus : memiliki status
    ReportProvider "1" --> "1" ReportRepository : mengakses data
    ```

    ## Ringkasan Komponen & Konsistensi Dart

| Komponen / Class | Jenis | File Dart Target (M04) | Catatan |
| :--- | :--- | :--- | :--- |
| **Report** | Model Utama | `lib/models/report.dart` | Menyimpan data laporan kerusakan, foto bukti, koordinat, dan status penanganan. |
| **LocationPoint** | Model Pendukung | `lib/models/location_point.dart` | Menyimpan nilai `latitude`, `longitude`, dan akurasi lokasi GPS perangkat. |
| **ReporterType** | Enum | `lib/models/report.dart` | Menentukan tipe pelapor (`ANONIM` atau `TERIDENTIFIKASI`). |
| **ReportStatus** | Enum | `lib/models/report.dart` | Mengatur status penanganan (`SUBMITTED`, `IN_REVIEW`, `RESOLVED`, `ARCHIVED`). |
| **ReportRepository** | Interface | `lib/repositories/report_repository.dart` | Kontrak abstraksi akses data (`getAll`, `add`, `update`, `remove`, `clear`). |
| **ReportProvider** | State Provider | `lib/providers/report_provider.dart` | Mengelola state daftar laporan dan memanggil `notifyListeners()` saat data berubah. |