# User Stories LaporFasilitas

**Versi:** 1.0  
**Terakhir diperbarui:** 2026-12-03  
**Kelompok:** Kelompok MAX (Mahesa Yoga - 2300016149, Bintang Raif Fauzan - 2300016043)

## US-01 Kirim Laporan Kerusakan Fasilitas dengan Foto Bukti
**Prioritas:** Must  
**Req ID:** FR-01  
> Sebagai **civitas akademika (mahasiswa, dosen, atau staf)**,  
> saya ingin **melaporkan kerusakan fasilitas kampus dengan melampirkan foto bukti, kategori, nama gedung/ruangan, dan deskripsi kerusakan**,  
> agar **kerusakan sarana prasarana dapat segera tercatat dan ditindaklanjuti oleh pengelola kampus**.

**Acceptance Criteria:**
```gherkin
Given pengguna membuka halaman Buat Laporan Kerusakan
When pengguna melampirkan foto bukti kerusakan, memilih kategori, mengisi lokasi dan deskripsi dengan valid, lalu mengetuk Kirim
Then laporan tersimpan di sistem dan muncul di daftar laporan
And status awal laporan tercatat sebagai SUBMITTED
And muncul notifikasi "Laporan kerusakan berhasil dikirim"```

## US-02 Validasi Lokasi & Koordinat Fasilitas
**Prioritas:** Must  
**Req ID:** FR-02  
> Sebagai **pelapor kerusakan fasilitas**,  
> saya ingin **mencantumkan titik koordinat lokasi saat ini beserta keterangan gedung/ruangan pada laporan**,  
> agar **petugas sarpras dapat menemukan lokasi fasilitas yang rusak secara akurat**.

**Acceptance Criteria:**
```gherkin
Given pengguna berada di halaman Buat Laporan dan izin lokasi aktif
When pengguna mengetuk tombol ambil lokasi fasilitas
Then sistem menampilkan koordinat lokasi (latitude dan longitude) pada formulir laporan
And koordinat tersebut ikut tersimpan bersama data laporan saat dikirim```

## US-03 Kirim Laporan Secara Anonim
**Prioritas:** Must  
**Req ID:** FR-03  
> Sebagai **pelapor di lingkungan kampus**,  
> saya ingin **mengirimkan laporan kerusakan fasilitas tanpa menyertakan identitas pribadi**,  
> agar **privasi saya tetap terlindungi saat melaporkan fasilitas tertentu**.

**Acceptance Criteria:**
```gherkin
Given pengguna berada di halaman Buat Laporan
When pengguna memilih opsi pelaporan ANONIM dan mengirimkan laporan
Then laporan tersimpan dengan tipe pelapor ANONIM tanpa menyimpan identitas pengguna
And laporan tetap dapat dipantau statusnya pada daftar laporan```

## US-04 Lacak Status Penanganan Laporan
**Prioritas:** Must  
**Req ID:** FR-04  
> Sebagai **civitas akademika**,  
> saya ingin **melihat daftar laporan beserta rincian dan status penanganannya (menunggu, diproses, atau selesai)**,  
> agar **saya dapat memantau perkembangan perbaikan fasilitas yang telah dilaporkan**.

**Acceptance Criteria:**
```gherkin
Given terdapat laporan kerusakan yang tersimpan di sistem
When pengguna membuka halaman Daftar Laporan dan memilih salah satu item laporan
Then sistem menampilkan rincian foto bukti, lokasi gedung/koordinat, deskripsi, waktu lapor, dan status penanganan terkini```

## US-05 Perbarui Status Penanganan Fasilitas
**Prioritas:** Must  
**Req ID:** FR-05  
> Sebagai **pengelola sarana dan prasarana kampus**,  
> saya ingin **memperbarui status penanganan laporan kerusakan fasilitas**,  
> agar **pelapor mengetahui progres tindak lanjut perbaikan secara transparan**.

**Acceptance Criteria:**
```gherkin
Given laporan kerusakan tersedia di daftar laporan
When pengelola mengubah status laporan (misalnya dari SUBMITTED ke IN_REVIEW atau RESOLVED) dan menyimpannya
Then status laporan diperbarui di sistem dan langsung terlihat pada halaman daftar maupun detail laporan```

## US-PRV-03 Tarik Laporan / Hapus Semua Data (WAJIB)
**Prioritas:** Must  
**Req ID:** PRV-03  
> Sebagai **pengguna LaporFasilitas**,  
> saya ingin **menarik laporan yang saya buat atau menghapus seluruh data laporan saya dari aplikasi**,  
> agar **saya memiliki kendali penuh atas data pribadi dan riwayat laporan saya di perangkat**.

**Acceptance Criteria:**
```gherkin
Given pengguna membuka rincian laporan atau menu Pengaturan Privasi
When pengguna memilih "Tarik Laporan" atau "Hapus Semua Data" dan melakukan konfirmasi
Then data laporan terkait terhapus secara permanen dari penyimpanan perangkat
And daftar laporan diperbarui tanpa menampilkan data yang telah dihapus
And muncul notifikasi "Data berhasil dihapus"```

## US-06 Lihat Kebijakan Privasi & Perlindungan Data
**Prioritas:** Should  
**Req ID:** PRV-05  
> Sebagai **pengguna LaporFasilitas**,  
> saya ingin **membaca informasi kebijakan privasi terkait pengelolaan foto, lokasi, dan identitas laporan**,  
> agar **saya memahami bagaimana hak privasi saya dilindungi sesuai prinsip perlindungan data pribadi**.

**Acceptance Criteria:**
```gherkin
Given pengguna membuka menu Profil / Pengaturan Privasi
When pengguna memilih menu Kebijakan Privasi
Then sistem menampilkan dokumen kebijakan privasi aplikasi LaporFasilitas```