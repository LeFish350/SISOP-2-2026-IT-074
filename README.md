# SISOP-2-2026-IT-074

| No | Nama | NRP |
|---|---|---|
| 1 | Mahrinza Redouane Zakariyah | 5027251074 |

---

## Soal 1: Kasir Kedai Uncle Muthu

### Deskripsi Tugas
Membuat program C (`kasir_muthu.c`) yang mampu melakukan operasi manajemen *file* dan direktori dasar, termasuk pembuatan folder, pembuatan *file* berekstensi `.csv` dan `.txt`, pengarsipan menggunakan format `.zip`, serta penanganan *error* (*error handling*) apabila direktori yang ingin dibuat sudah eksis.

### Kendala dan Penyelesaian Git
Pada awalnya, terdapat kesalahan pada format repositori GitHub di mana struktur folder tidak langsung terlihat di *branch* `main` dan *file* hasil kompilasi (`kasir_muthu`) ikut terunggah.
* **Penyelesaian:** Melakukan inisialisasi ulang Git, menggunakan `git branch -M main` untuk memastikan *branch* utama yang digunakan, dan memanfaatkan `.gitignore` untuk mencegah *file executable* (hasil kompilasi) masuk ke dalam repositori secara tidak sengaja. 

---

## Soal 2: Daemon Process (Contract)

### Deskripsi Tugas
Mengimplementasikan *Daemon Process* menggunakan bahasa C (`contract_daemon.c`) yang berjalan di latar belakang tanpa henti. Daemon ini bertugas memantau dan menjaga integritas sebuah *file* secara otomatis.

### Alur Kerja Kode
1.  **Inisialisasi Daemon:** Menggunakan fungsi standar `fork()`, `setsid()`, dan `umask(0)` untuk memisahkan proses dari terminal, namun mempertahankan direktori aktif saat ini (`chdir(cwd)`) agar *file log* tetap tersimpan di dalam folder `soal_2`.
2.  **Pemantauan Kontrak (1 Detik):** Loop utama menggunakan `sleep(1)` akan mengeksekusi fungsi pemantauan yang membaca `contract.txt`. Jika *file* hilang atau isinya tidak sesuai dengan teks patokan awal, program akan otomatis merestorasi *file* tersebut dan mencetak `contract violated.` ke dalam `work.log`.
3.  **Pencatatan Status (5 Detik):** Menggunakan sebuah variabel *counter*, setiap kelipatan 5 detik program memanggil fungsi pencatat untuk menambahkan baris teks `still working...` dengan status acak (`[awake]`, `[drifting]`, `[numbness]`) ke `work.log`.
4.  **Penanganan Sinyal Kematian:** Menggunakan `signal(SIGTERM, handle_sigterm)` untuk menangkap perintah `kill` dari sistem. Sebelum proses benar-benar berhenti, program menyempatkan diri untuk menulis pesan perpisahan `"We really weren’t meant to be together"` ke dalam *log*.

---

## Soal 3: One Letter for Destiny (Angel Daemon)

### Deskripsi Tugas
Membuat program *daemon* tingkat lanjut (`angel.c`) yang mampu menerima argumen layaknya aplikasi utuh (CLI), memanipulasi namanya di daftar proses sistem (menjadi `maya`), serta menjalankan enkripsi Base64 dan pencatatan *log* yang terformat dengan *timestamp*.

### Alur Kerja dan Solusi Permasalahan
1.  **Manipulasi Nama Proses (Spoofing):** Untuk mengubah nama di `ps aux`, `argv[0]` ditimpa dengan string `"maya"`. 
    * **Permasalahan:** Sempat muncul karakter sisa (misal: `maya el -daemon`).
    * **Solusi:** Membersihkan seluruh memori array `argv` menggunakan `memset()` berdasarkan panjang string masing-masing sebelum menimpa nama baru.
2.  **Pencegahan Duplikasi (Singleton):** * **Permasalahan:** Menjalankan `./angel -daemon` berkali-kali menyebabkan proses menumpuk di memori.
    * **Solusi:** Mengimplementasikan pembuatan *file* `angel.pid` yang menyimpan ID proses saat daemon hidup. Saat argumen `-daemon` dipanggil, program akan mengecek keberadaan *file* ini; jika ada, program menolak eksekusi ganda.
3.  **Enkripsi Base64 via Exec:** Alih-alih menulis ulang pustaka Base64 di C, program menggunakan `fork()` dan mengeksekusi utilitas bawaan Linux menggunakan keluarga fungsi `exec` (menghindari penggunaan `system()`) untuk melakukan enkripsi dan dekripsi *file* `LoveLetter.txt`.
4.  **Logging Otomatis:** Setiap eksekusi argumen (`-daemon`, `-decrypt`, `-kill`) dan siklus penulisan (*secret*) serta enkripsi (*surprise*) akan dicatat ke dalam `ethereal.log` lengkap dengan waktu sistem (hari, bulan, tahun, jam, menit, detik) dan status eksekusi (`RUNNING`, `SUCCESS`, atau `ERROR`).

---
