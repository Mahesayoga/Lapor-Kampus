# Traceability Matrix — LaporFasilitas

**Versi:** 1.0  
**Terakhir diperbarui:** 2026-12-03  
**Kelompok:** Kelompok MAX (Mahesa Yoga - 2300016149, Bintang Raif Fauzan - 2300016043)

## Tabel 1: Kebutuhan Fungsional

| ID FR | Deskripsi Singkat | User Story | Use Case | Layar (Figma) | Status M04 | Test ID |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **FR-01** | Kirim laporan kerusakan (foto, kategori, gedung/ruangan, deskripsi) | US-01 | UC-01 | TBD M03 | Belum | T-01 |
| **FR-02** | Ambil koordinat lokasi (`latitude`, `longitude`) via GPS perangkat | US-02 | UC-02 | TBD M03 | Belum | T-02 |
| **FR-03** | Kirim laporan dengan opsi mode `ANONIM` tanpa menyimpan identitas pelapor | US-03 | UC-03 | TBD M03 | Belum | T-03 |
| **FR-04** | Lacak daftar dan rincian status laporan kerusakan | US-04 | UC-04 | TBD M03 | Belum | T-04 |
| **FR-05** | Perbarui status penanganan laporan (`SUBMITTED`, `IN_REVIEW`, `RESOLVED`, `ARCHIVED`) | US-05 | UC-05 | TBD M03 | Belum | T-05 |
| **PRV-03** | Tarik laporan atau hapus data laporan dari penyimpanan perangkat | US-PRV-03 | UC-06 | TBD M03 | Belum | T-06 |
| **PRV-05** | Lihat kebijakan privasi terkait pengelolaan foto, lokasi, dan identitas | US-PRV-05 | UC-07 | TBD M03 | Belum | T-07 |

> Kolom **Layar (Figma)** boleh diisi `"TBD M03"` terlebih dahulu dan dilengkapi saat M03, sedangkan **Status M04** diperbarui saat implementasi M04.

## Tabel 2: Kebutuhan Non-Fungsional Kritis

| ID NFR | Kategori | Deskripsi | Cara Verifikasi | Berlaku di | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **PRV-03** | Privasi | Pengguna dapat menarik laporan / menghapus data terkait dengan konfirmasi jelas | Uji manual alur hapus & konfirmasi | M04 | Belum |
| **PRV-05** | Privasi | Kebijakan privasi tersedia dan mudah diakses oleh pengguna | Cek menu kebijakan privasi & konten dokumen | M01 / M04 | Belum |
| **SEC-02** | Keamanan | Kriptografi / hashing kredensial & keamanan data sensitif sesuai standar proyek | Code review implementasi service keamanan | M01 / M04 | Belum |
| **UX-03** | UX | Pesan validasi / error jelas saat input form atau lokasi belum lengkap | Uji submit form tidak lengkap & cek pesan | M04 | Belum |

## Tabel 3: Sequence Diagram Method

| Skenario | Pesan dalam Diagram | Method Dart yang Akan Dibuat | File |
| :--- | :--- | :--- | :--- |
| **Skenario 1** | `S ->> L: getCurrentLocation()` | `LocationService.getCurrentLocation()` | `lib/services/location_service.dart` |
| **Skenario 1** | `S ->> P: submitReport(report)` | `ReportProvider.submitReport()` | `lib/providers/report_provider.dart` |
| **Skenario 1** | `P ->> R: add(report)` | `ReportRepository.add()` | `lib/repositories/report_repository.dart` |
| **Skenario 1** | `P ->> P: notifyListeners()` | Dipanggil setelah mutasi data laporan | `lib/providers/report_provider.dart` |
| **Skenario 2** | `D ->> P: removeReport(reportId)` | `ReportProvider.removeReport()` | `lib/providers/report_provider.dart` |
| **Skenario 2** | `P ->> R: remove(reportId)` | `ReportRepository.remove()` | `lib/repositories/report_repository.dart` |
| **Skenario 2** | `P ->> ST: clearSensitiveCache()` | `StorageService.clearSensitiveCache()` | `lib/services/storage_service.dart` |
| **Skenario 2** | `P ->> P: notifyListeners()` | Dipanggil setelah penghapusan data | `lib/providers/report_provider.dart` |