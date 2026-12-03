# Software Requirements Specification (SRS) — LaporFasilitas

**Versi:** 1.0  
**Terakhir diperbarui:** 2026-12-03  
**Kelompok:** Kelompok MAX (Mahesa Yoga - 2300016149, Bintang Raif Fauzan - 2300016043)

## 1. Pendahuluan
### 1.1 Tujuan Dokumen
Dokumen ini mendefinisikan kebutuhan fungsional, kebutuhan privasi, dan kebutuhan non-fungsional untuk aplikasi mobile *cross-platform* **LaporFasilitas** sebagai acuan perancangan arsitektur, diagram pemodelan, dan implementasi Flutter.

### 1.2 Lingkup Produk
**LaporFasilitas** digunakan oleh civitas akademika (mahasiswa, dosen, dan staf) serta pengelola sarana dan prasarana kampus untuk melaporkan kerusakan fasilitas kampus, melampirkan foto bukti, mencantumkan koordinat lokasi dan keterangan gedung/ruangan, memilih mode pelaporan teridentifikasi atau anonim, melacak status penanganan, memperbarui status penanganan, serta mengelola data pribadi/riwayat laporan.

### 1.3 Definisi & Istilah
* **SUBMITTED (Menunggu):** Status awal laporan kerusakan setelah berhasil dikirim dan belum diproses lebih lanjut.
* **IN_REVIEW (Diproses):** Status laporan ketika sedang ditinjau atau ditangani oleh pihak pengelola/petugas.
* **RESOLVED (Selesai):** Status laporan ketika penanganan atau perbaikan fasilitas telah dinyatakan selesai.
* **ANONIM:** Mode pengiriman laporan tanpa menyimpan identitas pribadi pelapor pada data laporan.
* **TERIDENTIFIKASI:** Mode pengiriman laporan dengan menyertakan informasi identitas pelapor sesuai ketentuan aplikasi.

## 2. Kebutuhan Fungsional (Functional Requirements)

| Req ID | Nama Kebutuhan | Deskripsi | Sumber User Story |
| :--- | :--- | :--- | :--- |
| **FR-01** | Kirim Laporan Kerusakan dengan Foto Bukti | Sistem harus memungkinkan pengguna membuat dan mengirim laporan kerusakan fasilitas dengan melampirkan foto bukti, memilih kategori kerusakan, mengisi nama gedung/ruangan dan deskripsi yang valid, menetapkan status awal `SUBMITTED`, serta menampilkan notifikasi *"Laporan kerusakan berhasil dikirim"*. | US-01 |
| **FR-02** | Validasi Lokasi & Koordinat Fasilitas | Sistem harus memungkinkan pengguna mengambil titik koordinat lokasi saat ini (`latitude` dan `longitude`) saat izin lokasi aktif serta menyimpan koordinat tersebut bersama keterangan gedung/ruangan pada data laporan. | US-02 |
| **FR-03** | Kirim Laporan Secara Anonim | Sistem harus menyediakan opsi pelaporan `ANONIM` pada halaman buat laporan sehingga laporan tersimpan tanpa identitas pribadi pelapor dan tetap dapat dipantau statusnya pada daftar laporan. | US-03 |
| **FR-04** | Lacak Status Penanganan Laporan | Sistem harus menampilkan daftar laporan dan halaman rincian laporan yang memuat foto bukti, lokasi gedung/koordinat, deskripsi, waktu lapor, serta status penanganan terkini (`SUBMITTED`/Menunggu, `IN_REVIEW`/Diproses, atau `RESOLVED`/Selesai). | US-04 |
| **FR-05** | Perbarui Status Penanganan Fasilitas | Sistem harus memungkinkan pengelola sarana dan prasarana mengubah status laporan (misalnya dari `SUBMITTED` ke `IN_REVIEW` atau `RESOLVED`) dan langsung memperbarui tampilan pada daftar maupun detail laporan. | US-05 |

## 3. Kebutuhan Privasi & Perlindungan Data (Privacy Requirements)

| Req ID | Nama Kebutuhan | Deskripsi | Sumber User Story |
| :--- | :--- | :--- | :--- |
| **PRV-03** | Tarik Laporan / Hapus Semua Data | Sistem harus memungkinkan pengguna menarik laporan tertentu atau menghapus seluruh data laporan dari penyimpanan perangkat setelah konfirmasi, menghapusnya secara permanen dari daftar/penyimpanan terkait, dan menampilkan notifikasi *"Data berhasil dihapus"*. | US-PRV-03 |
| **PRV-05** | Kebijakan Privasi & Perlindungan Data | Sistem harus menyediakan akses menu **Kebijakan Privasi** (dari Profil / Pengaturan Privasi) yang menampilkan informasi pengelolaan foto bukti, data lokasi/koordinat, dan identitas laporan sesuai prinsip perlindungan data pribadi. | US-06 |

## 4. Kebutuhan Non-Fungsional (Non-Functional Requirements)
* **NFR-01 Kompatibilitas Platform:** Aplikasi dikembangkan menggunakan Flutter agar dapat berjalan secara *cross-platform* pada perangkat mobile yang didukung.
* **NFR-02 Kegunaan (Usability):** Antarmuka formulir pelaporan, pelacakan status, dan pengaturan privasi dirancang jelas, terstruktur, dan mudah dipahami oleh civitas akademika maupun pengelola fasilitas.
* **NFR-03 Keandalan & Validasi Input:** Sistem memvalidasi kelengkapan data wajib (foto bukti, kategori, lokasi, dan deskripsi) sebelum pengiriman agar data laporan konsisten.
* **NFR-04 Keamanan & Privasi Data:** Data pelaporan anonim tidak menyimpan identitas pribadi pelapor, dan penghapusan data (`PRV-03`) dilakukan secara permanen setelah konfirmasi pengguna.
* **NFR-05 Performa & Responsivitas:** Pembaruan status laporan, pemuatan daftar/detail laporan, dan notifikasi umpan balik pengguna tampil dengan responsif pada penggunaan normal.
