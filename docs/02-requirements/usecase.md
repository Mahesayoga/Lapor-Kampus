# Use Case Specification & Diagram — LaporFasilitas

**Versi:** 1.0  
**Terakhir diperbarui:** 2026-12-03  
**Kelompok:** Kelompok MAX (Mahesa Yoga - 2300016149, Bintang Raif Fauzan - 2300016043)

## 1. Aktor Sistem
- **Civitas Akademika (Pelapor):** Mahasiswa, dosen, atau staf kampus yang membuat laporan kerusakan fasilitas, melampirkan foto bukti dan lokasi, memilih mode anonim, memantau status laporan, menarik/menghapus data laporan, serta membaca kebijakan privasi.
- **Pengelola Sarpras:** Pihak pengelola sarana dan prasarana kampus yang meninjau laporan masuk dan memperbarui status penanganan fasilitas.
- **Layanan Lokasi Perangkat (GPS):** Sistem/sensor lokasi pada perangkat mobile yang menyediakan koordinat `latitude` dan `longitude` saat izin lokasi aktif.

## 2. Diagram Use Case (Mermaid)

```mermaid
flowchart LR
    Pelapor(["Civitas Akademika (Pelapor)"])
    Pengelola(["Pengelola Sarpras"])
    GPS(["Layanan Lokasi Perangkat (GPS)"])

    subgraph Sistem ["Sistem LaporFasilitas"]
        UC01["UC-01: Kirim Laporan Kerusakan<br/>(FR-01)"]
        UC02["UC-02: Ambil Koordinat Lokasi<br/>(FR-02)"]
        UC03["UC-03: Kirim Laporan Anonim<br/>(FR-03)"]
        UC04["UC-04: Lacak Status Laporan<br/>(FR-04)"]
        UC05["UC-05: Perbarui Status Penanganan<br/>(FR-05)"]
        UC06["UC-06: Tarik Laporan / Hapus Data<br/>(PRV-03)"]
        UC07["UC-07: Lihat Kebijakan Privasi<br/>(PRV-05)"]
    end

    Pelapor --> UC01
    Pelapor --> UC04
    Pelapor --> UC06
    Pelapor --> UC07

    UC01 -->|include| UC02
    UC03 -.->|extend| UC01
    UC02 --> GPS

    Pengelola --> UC04
    Pengelola --> UC05
    ```

    ## 3. Spesifikasi Ringkas Use Case

| Use Case ID | Nama Use Case | Aktor Utama | Req ID | Alur Utama (Main Flow) | Kondisi Akhir (Postcondition) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **UC-01** | Kirim Laporan Kerusakan | Civitas Akademika | FR-01 | 1. Pelapor membuka halaman Buat Laporan.<br>2. Pelapor melampirkan foto bukti, memilih kategori, mengisi gedung/ruangan dan deskripsi.<br>3. Sistem memvalidasi input dan menyimpan laporan. | Laporan tersimpan dengan status `SUBMITTED` dan muncul notifikasi *"Laporan kerusakan berhasil dikirim"*. |
| **UC-02** | Ambil Koordinat Lokasi | Civitas Akademika, Layanan GPS | FR-02 | 1. Pelapor mengetuk tombol ambil lokasi saat izin lokasi aktif.<br>2. Sistem membaca `latitude` dan `longitude` dari GPS perangkat.<br>3. Koordinat ditampilkan di formulir laporan. | Titik koordinat terlampir dan tersimpan bersama data laporan. |
| **UC-03** | Kirim Laporan Anonim | Civitas Akademika | FR-03 | 1. Pada formulir laporan, pelapor mengaktifkan opsi `ANONIM`.<br>2. Pelapor mengirimkan laporan kerusakan. | Laporan tersimpan dengan tipe pelapor `ANONIM` tanpa menyimpan identitas pelapor, dan tetap dapat dipantau statusnya. |
| **UC-04** | Lacak Status Laporan | Civitas Akademika, Pengelola Sarpras | FR-04 | 1. Pengguna membuka halaman Daftar Laporan.<br>2. Pengguna memilih salah satu item laporan untuk melihat detail. | Rincian foto bukti, lokasi gedung/koordinat, deskripsi, waktu lapor, dan status terkini ditampilkan. |
| **UC-05** | Perbarui Status Penanganan | Pengelola Sarpras | FR-05 | 1. Pengelola membuka detail laporan kerusakan.<br>2. Pengelola mengubah status (`SUBMITTED` → `IN_REVIEW` / `RESOLVED`) dan menyimpan perubahan. | Status laporan terbarui di sistem dan langsung terlihat pada daftar serta detail laporan. |
| **UC-06** | Tarik Laporan / Hapus Data | Civitas Akademika | PRV-03 | 1. Pelapor memilih menu "Tarik Laporan" atau "Hapus Semua Data".<br>2. Pelapor menyetujui dialog konfirmasi penghapusan. | Data laporan terkait terhapus permanen dari penyimpanan perangkat dan muncul notifikasi *"Data berhasil dihapus"*. |
| **UC-07** | Lihat Kebijakan Privasi | Civitas Akademika | PRV-05 | 1. Pelapor membuka menu Profil / Pengaturan Privasi.<br>2. Pelapor memilih menu Kebijakan Privasi. | Dokumen kebijakan privasi pengelolaan foto, lokasi, dan identitas ditampilkan. |