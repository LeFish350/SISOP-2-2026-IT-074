# SISOP-2-2026-IT-074

| No | Nama | NRP |
|---|---|---|
| 1 | Mahrinza Redouane Zakariyah | 5027251074 |

---

## Soal 1: Kasir Kedai Uncle Muthu

### Deskripsi Tugas
Membuat program C "kasir_muthu.c" yang mampu melakukan operasi manajemen file dan direktori dasar, termasuk pembuatan folder, pembuatan file berekstensi .csv dan .txt, pengarsipan menggunakan format .zip, serta error handling apabila direktori yang ingin dibuat sudah eksis.


### Program Code | kasir_muthu.c

```c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

void cek_error(int status) {
    if (!WIFEXITED(status) || WEXITSTATUS(status) != 0) {
        printf("[ERROR] Aiyaa! Proses gagal, file atau folder tidak ditemukan.\n");
        exit(EXIT_FAILURE);
    }
}

int main() {
    pid_t pid;
    int status;

    pid = fork();
    if (pid < 0) exit(EXIT_FAILURE);
    if (pid == 0) {
        execlp("mkdir", "mkdir", "brankas_kedai", NULL);
        exit(EXIT_FAILURE);
    } else {
        waitpid(pid, &status, 0);
        cek_error(status);
    }

    pid = fork();
    if (pid < 0) exit(EXIT_FAILURE);
    if (pid == 0) {
        
        execlp("cp", "cp", "buku_hutang.csv", "brankas_kedai/", NULL);
        exit(EXIT_FAILURE);
    } else {
        waitpid(pid, &status, 0);
        cek_error(status);
    }

    pid = fork();
    if (pid < 0) exit(EXIT_FAILURE);
    if (pid == 0) {
        execlp("bash", "bash", "-c", "grep 'Belum Lunas' brankas_kedai/buku_hutang.csv > brankas_kedai/daftar_penunggak.txt", NULL);
        exit(EXIT_FAILURE);
    } else {
        waitpid(pid, &status, 0);
        cek_error(status);
    }

    pid = fork();
    if (pid < 0) exit(EXIT_FAILURE);
    if (pid == 0) {
        execlp("zip", "zip", "-r", "rahasia_muthu.zip", "brankas_kedai", NULL);
        exit(EXIT_FAILURE);
    } else {
        waitpid(pid, &status, 0);
        cek_error(status);
    }
    printf("[INFO] Fuhh, selamat! Buku hutang dan daftar penagihan berhasil diamankan.\n");

    return 0;
}
```

### Penjelasan Kode

**kasir_muthu.c**

Program bertugas mengelola dokumen laporan hutang secara otomatis menggunakan teknik fork (pembelahan proses) dan exec. Langkah pertama adalah menyiapkan library sistem dan membuat sebuah fungsi utilitas cek_error. Fungsi ini bertugas memantau status setiap proses; jika ada perintah yang gagal dieksekusi atau file tidak ditemukan, program akan langsung dihentikan sembari mencetak peringatan "Aiyaa!".

```c
void cek_error(int status) {
    if (!WIFEXITED(status) || WEXITSTATUS(status) != 0) {
        printf("[ERROR] Aiyaa! Proses gagal, file atau folder tidak ditemukan.\n");
        exit(EXIT_FAILURE);
    }
}
```

Memasuki fungsi utama, program menjalankan serangkaian instruksi secara berurutan. Pada proses fork pertama, program memanggil perintah bawaan Linux mkdir untuk membuat direktori bernama brankas_kedai. Setelah direktori selesai dibuat dan dicek keamanannya, program melakukan fork kedua untuk menyalin (cp) file buku_hutang.csv ke dalam direktori tersebut.

```c
int main() {
    pid_t pid;
    int status;

    pid = fork();
    if (pid < 0) exit(EXIT_FAILURE);
    if (pid == 0) {
        execlp("mkdir", "mkdir", "brankas_kedai", NULL);
        exit(EXIT_FAILURE);
    } else {
        waitpid(pid, &status, 0);
        cek_error(status);
    }

    pid = fork();
    if (pid < 0) exit(EXIT_FAILURE);
    if (pid == 0) {
        
        execlp("cp", "cp", "buku_hutang.csv", "brankas_kedai/", NULL);
        exit(EXIT_FAILURE);
    } else {
        waitpid(pid, &status, 0);
        cek_error(status);
    }
```

Selanjutnya, pada proses fork ketiga, program menyaring data dari file CSV tersebut. Menggunakan bantuan terminal bash, program menjalankan utilitas grep untuk mencari baris teks yang mengandung kata 'Belum Lunas', lalu hasilnya langsung dialirkan (>) menjadi file baru bernama daftar_penunggak.txt.

```c
pid = fork();
    if (pid < 0) exit(EXIT_FAILURE);
    if (pid == 0) {
        execlp("bash", "bash", "-c", "grep 'Belum Lunas' brankas_kedai/buku_hutang.csv > brankas_kedai/daftar_penunggak.txt", NULL);
        exit(EXIT_FAILURE);
    } else {
        waitpid(pid, &status, 0);
        cek_error(status);
    }
```

Terakhir, pada proses fork keempat, program membungkus keseluruhan direktori brankas_kedai beserta isinya ke dalam sebuah arsip terkompresi menggunakan perintah zip. Jika seluruh rantai proses dari atas hingga bawah ini berhasil dijalankan tanpa memicu fungsi error, program akan mencetak pesan keberhasilan (Fuhh, selamat!) dan berhenti dengan normal.

```c
pid = fork();
    if (pid < 0) exit(EXIT_FAILURE);
    if (pid == 0) {
        execlp("zip", "zip", "-r", "rahasia_muthu.zip", "brankas_kedai", NULL);
        exit(EXIT_FAILURE);
    } else {
        waitpid(pid, &status, 0);
        cek_error(status);
    }
    printf("[INFO] Fuhh, selamat! Buku hutang dan daftar penagihan berhasil diamankan.\n");

    return 0;
}
```

### Output

- **buku_hutang.csv**

<img width="1919" height="473" alt="1_buku_hutang_csv" src="https://github.com/user-attachments/assets/0be94c84-f146-47cc-9781-4a12f47c0b99" />

- **./kasir_muthu | cat daftar_penunggak.txt**

<img width="1919" height="561" alt="1_kasir_muthu" src="https://github.com/user-attachments/assets/3633c9da-a665-49f5-a05a-e65f9b89e702" />

- **./kasir_muthu kedua kalinya**

<img width="864" height="354" alt="1_kasir_muthu_kedua_kalinya" src="https://github.com/user-attachments/assets/974d6f36-85f6-4d02-907f-338ef05ba23c" />

- **tree**

<img width="510" height="223" alt="1_tree" src="https://github.com/user-attachments/assets/bf6b1d0d-3a4b-4d6c-8b1b-fcaed06c0e2f" />

### Kendala
Pada awalnya, terdapat kesalahan pada format repositori GitHub di mana struktur folder tidak langsung terlihat di branch main dan file hasil kompilasi "kasir_muthu" ikut terunggah.
* **Solusi:** Melakukan inisialisasi ulang Git, menggunakan git branch -M main untuk memastikan *branch* utama yang digunakan, dan memanfaatkan .gitignore untuk mencegah hasil kompilasi masuk ke dalam repositori secara tidak sengaja.

---

## Soal 2: Daemon Process (Contract)

### Deskripsi Tugas
Mengimplementasikan Daemon Process menggunakan bahasa C contract_daemon.c yang berjalan di latar belakang tanpa henti. Daemon ini bertugas memantau dan menjaga integritas sebuah file secara otomatis.

### Alur Kerja Kode
1.  **Inisialisasi Daemon:** Menggunakan fungsi standar fork(), setsid(), dan umask(0) untuk memisahkan proses dari terminal, namun mempertahankan direktori aktif saat ini (chdir(cwd)) agar file lognya tetap tersimpan di dalam folder soal_2.
2.  **Pemantauan Kontrak (1 Detik):** Loop utama menggunakan sleep(1) akan mengeksekusi fungsi pemantauan yang membaca contract.txt. Jika file hilang atau isinya tidak sesuai dengan teks patokan awal, program akan otomatis merestorasi file tersebut dan mencetak contract violated. ke dalam work.log.
3.  **Pencatatan Status (5 Detik):** Menggunakan sebuah variabel counter, setiap kelipatan 5 detik program memanggil fungsi pencatat untuk menambahkan baris teks still working... dengan status acak awake, drifting, numbness, ke work.log.
4.  **Penanganan Sinyal Kematian:** Menggunakan signal(SIGTERM, handle_sigterm) untuk menangkap perintah kill dari sistem. Sebelum proses benar-benar berhenti, program menyempatkan diri untuk menulis pesan perpisahan "We really weren’t meant to be together" ke dalam *log*.

### Program Code | contract_daemon.c

```c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <string.h>
#include <time.h>
#include <signal.h>
#include <fcntl.h>

char direktori_aktif[1024];
char teks_patokan[512];

void ambil_waktu(char *wadah, size_t ukuran) {
    time_t sekarang = time(NULL);
    struct tm *info_waktu = localtime(&sekarang);
    strftime(wadah, ukuran, "%Y-%m-%d %H:%M:%S", info_waktu);
}

void buat_ulang_kontrak(const char *keterangan) {
    char stempel_waktu[64];
    ambil_waktu(stempel_waktu, sizeof(stempel_waktu));

    snprintf(teks_patokan, sizeof(teks_patokan), "\"A promise to keep going, even when unseen.\"\n%s: %s\n", keterangan, stempel_waktu);

    char rute_file[1024];
    snprintf(rute_file, sizeof(rute_file), "%s/contract.txt", direktori_aktif);

    FILE *berkas = fopen(rute_file, "w");
    if (berkas != NULL) {
        fputs(teks_patokan, berkas);
        fclose(berkas);
    }
}

void catat_log_kerja() {
    int nilai_acak = rand() % 3;
    char status[15];

    switch(nilai_acak) {
        case 0: strcpy(status, "[awake]"); break;
        case 1: strcpy(status, "[drifting]"); break;
        case 2: strcpy(status, "[numbness]"); break;
    }

    char rute_file[1024];
    snprintf(rute_file, sizeof(rute_file), "%s/work.log", direktori_aktif);

    FILE *berkas = fopen(rute_file, "a");
    if (berkas != NULL) {
        fprintf(berkas, "still working... %s\n", status);
        fclose(berkas);
    }
}

void pantau_keamanan_kontrak() {
    char rute_file[1024];
    snprintf(rute_file, sizeof(rute_file), "%s/contract.txt", direktori_aktif);

    FILE *berkas = fopen(rute_file, "r");
    if (berkas == NULL) {
        buat_ulang_kontrak("restored at");
        return;
    }

    char isi_saat_ini[512] = {0};
    fread(isi_saat_ini, 1, sizeof(isi_saat_ini) - 1, berkas);
    fclose(berkas);

    if (strcmp(isi_saat_ini, teks_patokan) != 0) {
        char rute_log[1024];
        snprintf(rute_log, sizeof(rute_log), "%s/work.log", direktori_aktif);

        FILE *berkas_log = fopen(rute_log, "a");
        if (berkas_log != NULL) {
            fprintf(berkas_log, "contract violated.\n");
            fclose(berkas_log);
        }
        buat_ulang_kontrak("restored at");
    }
}

void fungsi_kematian(int sinyal) {
    char rute_log[1024];
    snprintf(rute_log, sizeof(rute_log), "%s/work.log", direktori_aktif);
    FILE *berkas_log = fopen(rute_log, "a");
    if (berkas_log != NULL) {
        fprintf(berkas_log, "We really weren’t meant to be together\n");
        fclose(berkas_log);
    }
    exit(EXIT_SUCCESS);
}

void inisialisasi_daemon() {
    pid_t id_proses = fork();
    if (id_proses < 0) exit(EXIT_FAILURE);
    if (id_proses > 0) exit(EXIT_SUCCESS);
    if (setsid() < 0) exit(EXIT_FAILURE);
    
    id_proses = fork();
    if (id_proses < 0) exit(EXIT_FAILURE);
    if (id_proses > 0) exit(EXIT_SUCCESS);

    umask(0);
    chdir(direktori_aktif);

    close(STDIN_FILENO);
    close(STDOUT_FILENO);
    close(STDERR_FILENO);
}

int main() {
    getcwd(direktori_aktif, sizeof(direktori_aktif));
    inisialisasi_daemon();

    srand(time(NULL));
    signal(SIGTERM, fungsi_kematian);

    buat_ulang_kontrak("created at");

    int penghitung_detik = 0;
    while (1) {
        sleep(1);
        penghitung_detik++;

        pantau_keamanan_kontrak();

        if (penghitung_detik >= 5) {
            catat_log_kerja();
            penghitung_detik = 0;
        }
    }

    return 0;
}
```

### Penjelasan Kode

**contract_daemon.c**

Membuat program daemon (program yang berjalan diam-diam di latar belakang) untuk menjaga keamanan sebuah file. Langkah pertama adalah memuat semua library yang dibutuhkan dan membuat fungsi untuk mencetak teks kontrak awal beserta waktu pembuatannya ke dalam file contract.txt.

```c
char direktori_aktif[1024];
char teks_patokan[512];

void ambil_waktu(char *wadah, size_t ukuran) {
    time_t sekarang = time(NULL);
    struct tm *info_waktu = localtime(&sekarang);
    strftime(wadah, ukuran, "%Y-%m-%d %H:%M:%S", info_waktu);
}

void buat_ulang_kontrak(const char *keterangan) {
    char stempel_waktu[64];
    ambil_waktu(stempel_waktu, sizeof(stempel_waktu));

    snprintf(teks_patokan, sizeof(teks_patokan), "\"A promise to keep going, even when unseen.\"\n%s: %s\n", keterangan, stempel_waktu);

    char rute_file[1024];
    snprintf(rute_file, sizeof(rute_file), "%s/contract.txt", direktori_aktif);

    FILE *berkas = fopen(rute_file, "w");
    if (berkas != NULL) {
        fputs(teks_patokan, berkas);
        fclose(berkas);
    }
}
```

Selanjutnya, program memiliki fungsi untuk mencatat status kerja secara acak ke file work.log. Terdapat juga fungsi pemantau utama yang bertugas mengecek isi file kontrak secara terus-menerus. Jika file tersebut hilang atau isinya diubah paksa, program akan langsung mengembalikan isinya ke bentuk semula dan mencatat peringatan pelanggaran.

```c
void catat_log_kerja() {
    int nilai_acak = rand() % 3;
    char status[15];

    switch(nilai_acak) {
        case 0: strcpy(status, "[awake]"); break;
        case 1: strcpy(status, "[drifting]"); break;
        case 2: strcpy(status, "[numbness]"); break;
    }

    char rute_file[1024];
    snprintf(rute_file, sizeof(rute_file), "%s/work.log", direktori_aktif);

    FILE *berkas = fopen(rute_file, "a");
    if (berkas != NULL) {
        fprintf(berkas, "still working... %s\n", status);
        fclose(berkas);
    }
}

void pantau_keamanan_kontrak() {
    char rute_file[1024];
    snprintf(rute_file, sizeof(rute_file), "%s/contract.txt", direktori_aktif);

    FILE *berkas = fopen(rute_file, "r");
    if (berkas == NULL) {
        buat_ulang_kontrak("restored at");
        return;
    }

    char isi_saat_ini[512] = {0};
    fread(isi_saat_ini, 1, sizeof(isi_saat_ini) - 1, berkas);
    fclose(berkas);

    if (strcmp(isi_saat_ini, teks_patokan) != 0) {
        char rute_log[1024];
        snprintf(rute_log, sizeof(rute_log), "%s/work.log", direktori_aktif);

        FILE *berkas_log = fopen(rute_log, "a");
        if (berkas_log != NULL) {
            fprintf(berkas_log, "contract violated.\n");
            fclose(berkas_log);
        }
        buat_ulang_kontrak("restored at");
    }
}
```

Program juga dilengkapi dengan fungsi penangkap sinyal (SIGTERM) agar program sempat menulis pesan perpisahan sebelum dimatikan oleh sistem. Setelah itu, terdapat sekumpulan perintah wajib (fork dan setsid) untuk memutuskan program dari terminal dan mengubahnya menjadi daemon yang sesungguhnya.

```c
void fungsi_kematian(int sinyal) {
    char rute_log[1024];
    snprintf(rute_log, sizeof(rute_log), "%s/work.log", direktori_aktif);
    FILE *berkas_log = fopen(rute_log, "a");
    if (berkas_log != NULL) {
        fprintf(berkas_log, "We really weren’t meant to be together\n");
        fclose(berkas_log);
    }
    exit(EXIT_SUCCESS);
}

void inisialisasi_daemon() {
    pid_t id_proses = fork();
    if (id_proses < 0) exit(EXIT_FAILURE);
    if (id_proses > 0) exit(EXIT_SUCCESS);
    if (setsid() < 0) exit(EXIT_FAILURE);
    
    id_proses = fork();
    if (id_proses < 0) exit(EXIT_FAILURE);
    if (id_proses > 0) exit(EXIT_SUCCESS);

    umask(0);
    chdir(direktori_aktif);

    close(STDIN_FILENO);
    close(STDOUT_FILENO);
    close(STDERR_FILENO);
}
```

Terakhir, di dalam blok utama, program menyiapkan daemon, membuat file kontrak untuk pertama kalinya, dan langsung masuk ke dalam perulangan abadi tanpa henti. Di dalam perulangan ini, program akan tidur selama 1 detik, mengecek keamanan kontrak, lalu rutin mencetak log status kerja setiap kelipatan 5 detik.

```c
int main() {
    getcwd(direktori_aktif, sizeof(direktori_aktif));
    inisialisasi_daemon();

    srand(time(NULL));
    signal(SIGTERM, fungsi_kematian);

    buat_ulang_kontrak("created at");

    int penghitung_detik = 0;
    while (1) {
        sleep(1);
        penghitung_detik++;

        pantau_keamanan_kontrak();

        if (penghitung_detik >= 5) {
            catat_log_kerja();
            penghitung_detik = 0;
        }
    }

    return 0;
}
```

### Output

- **contract_daemon ---> contract.txt**

<img width="449" height="190" alt="contract daemon_ke_contract_txt" src="https://github.com/user-attachments/assets/41a537db-e7af-4de0-8384-853a897f14c1" />

- **Tes work.log**

<img width="729" height="604" alt="2_test_work_log" src="https://github.com/user-attachments/assets/daf156b6-9a76-4a5b-9913-3bcecf6577f2" />

- **Tes Pemulihan contract.txt**

<img width="417" height="194" alt="Pemulihan contract_txt" src="https://github.com/user-attachments/assets/33b99282-1b16-41af-878d-939317d5547f" />


- **Edit contract.txt**

<img width="485" height="90" alt="2_edit_contract_txt" src="https://github.com/user-attachments/assets/429d4fe9-6bb6-417e-93c0-57748d4128b4" />


- **Hasil Edit Contract.txt**

<img width="440" height="358" alt="2_hasiledit_contract_txt" src="https://github.com/user-attachments/assets/416929d4-75b1-47ff-bb99-dc5e9c4066d5" />

- **Kill PID contract_daemon**

<img width="426" height="362" alt="kill pid contract_daemon" src="https://github.com/user-attachments/assets/ba2308b5-eb64-49b0-a2e5-69412a03e7ea" />

<img width="404" height="259" alt="kill pid contract_daemon2" src="https://github.com/user-attachments/assets/f28dc2a0-1d26-47b5-be9b-85b9ece3c720" />

- **tree**

<img width="633" height="225" alt="2_tree" src="https://github.com/user-attachments/assets/961add47-3c99-406b-8b28-66053cad8378" />



### Kendala

**Tidak ada kendala**

---

## Soal 3: One Letter for Destiny (Angel Daemon)

### Deskripsi Tugas
Membuat program daemon tingkat lanjut "angel.c" yang mampu menerima argumen layaknya aplikasi utuh (CLI), memanipulasi namanya di daftar proses sistem menjadi "maya", serta menjalankan enkripsi Base64 dan pencatatan log yang terformat dengan timestamp.

### Alur Kerja, Kendala, dan Solusi Kendala
1.  **Manipulasi Nama Proses (Spoofing):** Untuk mengubah nama di ps aux, argv[0] ditimpa dengan string "maya". 
    * **Kendala:** Sempat muncul karakter sisa (misal: maya el -daemon).
    * **Solusi:** Membersihkan seluruh memori array argv menggunakan memset() berdasarkan panjang string masing-masing sebelum menimpa nama baru.
2.  **Pencegahan Duplikasi (Singleton):** * **kendala:** Menjalankan ./angel -daemon berkali-kali menyebabkan proses menumpuk di memori.
    * **Solusi:** Mengimplementasikan pembuatan file angel.pid yang menyimpan ID proses saat daemon hidup. Saat argumen -daemon dipanggil, program akan mengecek keberadaan file ini; jika ada, program menolak eksekusi ganda.
3.  **Enkripsi Base64 via Exec:** Alih-alih menulis ulang pustaka Base64 di C, program menggunakan fork() dan mengeksekusi utilitas bawaan Linux menggunakan keluarga fungsi exec (menghindari penggunaan system()) untuk melakukan enkripsi dan dekripsi file LoveLetter.txt.
4.  **Logging Otomatis:** Setiap eksekusi argumen (-daemon, -decrypt, -kill) dan siklus penulisan (secret) serta enkripsi (surprise) akan dicatat ke dalam ethereal.log lengkap dengan waktu sistem (hari, bulan, tahun, jam, menit, detik) dan status eksekusi (RUNNING, SUCCESS, atau ERROR).

### Program Code | angel.c
```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <fcntl.h>
#include <time.h>
#include <signal.h>

void write_log(const char* process_name, const char* status) {
    FILE *f = fopen("ethereal.log", "a");
    if (!f) return;
    time_t t = time(NULL);
    struct tm tm = *localtime(&t);
    fprintf(f, "[%02d:%02d:%04d]-[%02d:%02d:%02d]_%s_%s\n",
            tm.tm_mday, tm.tm_mon + 1, tm.tm_year + 1900,
            tm.tm_hour, tm.tm_min, tm.tm_sec,
            process_name, status);
    fclose(f);
}

void run_base64(int decode) {
    pid_t pid = fork();
    if (pid == 0) {
        if (decode) {
            execlp("bash", "bash", "-c", "base64 -d LoveLetter.txt", NULL);
        } else {
            execlp("bash", "bash", "-c", "base64 LoveLetter.txt > tmp.txt && mv tmp.txt LoveLetter.txt", NULL);
        }
        exit(0);
    } else {
        waitpid(pid, NULL, 0);
    }
}

void handle_decrypt() {
    write_log("decrypt", "RUNNING");
    if (access("LoveLetter.txt", F_OK) == -1) {
        printf("Error: File LoveLetter.txt tidak ditemukan!\n");
        write_log("decrypt", "ERROR");
        return;
    }
    run_base64(1);
    write_log("decrypt", "SUCCESS");
}

void handle_kill() {
    write_log("kill", "RUNNING");
    FILE *f = fopen("angel.pid", "r");
    if (!f) {
        printf("Error: Daemon belum berjalan!\n");
        write_log("kill", "ERROR");
        return;
    }
    pid_t pid;
    fscanf(f, "%d", &pid);
    fclose(f);

    if (kill(pid, SIGTERM) == 0) {
        remove("angel.pid");
        printf("Daemon maya berhasil dihentikan.\n");
        write_log("kill", "SUCCESS");
    } else {
        printf("Error: Gagal menghentikan daemon.\n");
        write_log("kill", "ERROR");
    }
}

void daemonize() {
    pid_t pid = fork();
    if (pid < 0) exit(EXIT_FAILURE);
    if (pid > 0) exit(EXIT_SUCCESS);
    if (setsid() < 0) exit(EXIT_FAILURE);
    pid = fork();
    if (pid < 0) exit(EXIT_FAILURE);
    if (pid > 0) exit(EXIT_SUCCESS);

    umask(0);
    
    close(STDIN_FILENO);
    close(STDOUT_FILENO);
    close(STDERR_FILENO);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Penggunaan:\n");
        printf("  ./angel -daemon  : jalankan sebagai daemon (nama proses: maya)\n");
        printf("  ./angel -decrypt : decrypt LoveLetter.txt\n");
        printf("  ./angel -kill    : kill proses\n");
        return 1;
    }

    if (strcmp(argv[1], "-decrypt") == 0) {
        handle_decrypt();
        return 0;
    }

    if (strcmp(argv[1], "-kill") == 0) {
        handle_kill();
        return 0;
    }

    if (strcmp(argv[1], "-daemon") == 0) {
        if (access("angel.pid", F_OK) != -1) {
            printf("Error: Daemon maya sudah berjalan! Tidak bisa membuat lebih dari satu.\n");
            return 1;
        }
        for (int i = 0; i < argc; i++) {
            memset(argv[i], 0, strlen(argv[i]));
        }
        strcpy(argv[0], "maya");
        daemonize();

        FILE *pid_file = fopen("angel.pid", "w");
        if (pid_file) {
            fprintf(pid_file, "%d\n", getpid());
            fclose(pid_file);
        }

        srand(time(NULL));
        const char *kalimat[] = {
            "aku akan fokus pada diriku sendiri",
            "aku mencintaimu dari sekarang hingga selamanya",
            "aku akan menjauh darimu, hingga takdir mempertemukan kita di versi kita yang terbaik.",
            "kalau aku dilahirkan kembali, aku tetap akan terus menyayangimu"
        };

        while (1) {
            write_log("secret", "RUNNING");
            FILE *f = fopen("LoveLetter.txt", "w");
            if (f) {
                int rand_idx = rand() % 4;
                fprintf(f, "%s\n", kalimat[rand_idx]);
                fclose(f);
                write_log("secret", "SUCCESS");
            } else {
                write_log("secret", "ERROR");
            }

            write_log("surprise", "RUNNING");
            run_base64(0); 
            write_log("surprise", "SUCCESS");

            sleep(10);
        }
    } else {
        printf("Argumen tidak dikenali.\n");
    }

    return 0;
}
```
### Penjelasan Kode

**angel.c**

Membuat daemon interaktif yang diatur melalui argumen terminal. Langkah pertamanya adalah menyiapkan fungsi utilitas untuk mencetak format log otomatis, serta fungsi pemanggil utilitas sistem untuk melakukan enkripsi dan dekripsi Base64.

```c
void write_log(const char* process_name, const char* status) {
    FILE *f = fopen("ethereal.log", "a");
    if (!f) return;
    time_t t = time(NULL);
    struct tm tm = *localtime(&t);
    fprintf(f, "[%02d:%02d:%04d]-[%02d:%02d:%02d]_%s_%s\n",
            tm.tm_mday, tm.tm_mon + 1, tm.tm_year + 1900,
            tm.tm_hour, tm.tm_min, tm.tm_sec,
            process_name, status);
    fclose(f);
}
```

Selanjutnya, program menyiapkan fungsi-fungsi utilitas utama. Fungsi run_base64 digunakan untuk menyandikan atau membuka file menggunakan perintah sistem secara aman lewat fork. Terdapat juga fungsi handle_decrypt untuk membaca surat, handle_kill untuk menghentikan daemon menggunakan nomor prosesnya (PID), serta fungsi standar daemonize agar program bisa berjalan senyap di latar belakang.

```c
void run_base64(int decode) {
    pid_t pid = fork();
    if (pid == 0) {
        if (decode) {
            execlp("bash", "bash", "-c", "base64 -d LoveLetter.txt", NULL);
        } else {
            execlp("bash", "bash", "-c", "base64 LoveLetter.txt > tmp.txt && mv tmp.txt LoveLetter.txt", NULL);
        }
        exit(0);
    } else {
        waitpid(pid, NULL, 0);
    }
}

void handle_decrypt() {
    write_log("decrypt", "RUNNING");
    if (access("LoveLetter.txt", F_OK) == -1) {
        printf("Error: File LoveLetter.txt tidak ditemukan!\n");
        write_log("decrypt", "ERROR");
        return;
    }
    run_base64(1);
    write_log("decrypt", "SUCCESS");
}

void handle_kill() {
    write_log("kill", "RUNNING");
    FILE *f = fopen("angel.pid", "r");
    if (!f) {
        printf("Error: Daemon belum berjalan!\n");
        write_log("kill", "ERROR");
        return;
    }
    pid_t pid;
    fscanf(f, "%d", &pid);
    fclose(f);

    if (kill(pid, SIGTERM) == 0) {
        remove("angel.pid");
        printf("Daemon maya berhasil dihentikan.\n");
        write_log("kill", "SUCCESS");
    } else {
        printf("Error: Gagal menghentikan daemon.\n");
        write_log("kill", "ERROR");
    }
}

void daemonize() {
    pid_t pid = fork();
    if (pid < 0) exit(EXIT_FAILURE);
    if (pid > 0) exit(EXIT_SUCCESS);
    if (setsid() < 0) exit(EXIT_FAILURE);
    pid = fork();
    if (pid < 0) exit(EXIT_FAILURE);
    if (pid > 0) exit(EXIT_SUCCESS);

    umask(0);
    
    close(STDIN_FILENO);
    close(STDOUT_FILENO);
    close(STDERR_FILENO);
}
```

Memasuki fungsi utama (main), program akan membaca argumen terminal dari pengguna. Khusus untuk argumen -daemon, program memiliki mekanisme pencegahan agar tidak ada dua daemon yang hidup bersamaan. Setelah itu, program membersihkan sisa memori argumen bawaannya dan mengganti namanya menjadi "maya" untuk mengelabui tabel proses sistem, lalu menyimpan ID prosesnya ke angel.pid.

```c
int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Penggunaan:\n");
        printf("  ./angel -daemon  : jalankan sebagai daemon (nama proses: maya)\n");
        printf("  ./angel -decrypt : decrypt LoveLetter.txt\n");
        printf("  ./angel -kill    : kill proses\n");
        return 1;
    }

    if (strcmp(argv[1], "-decrypt") == 0) {
        handle_decrypt();
        return 0;
    }

    if (strcmp(argv[1], "-kill") == 0) {
        handle_kill();
        return 0;
    }

    if (strcmp(argv[1], "-daemon") == 0) {
        if (access("angel.pid", F_OK) != -1) {
            printf("Error: Daemon maya sudah berjalan! Tidak bisa membuat lebih dari satu.\n");
            return 1;
        }
        for (int i = 0; i < argc; i++) {
            memset(argv[i], 0, strlen(argv[i]));
        }
        strcpy(argv[0], "maya");
        daemonize();

        FILE *pid_file = fopen("angel.pid", "w");
        if (pid_file) {
            fprintf(pid_file, "%d\n", getpid());
            fclose(pid_file);
        }

        srand(time(NULL));
        const char *kalimat[] = {
            "aku akan fokus pada diriku sendiri",
            "aku mencintaimu dari sekarang hingga selamanya",
            "aku akan menjauh darimu, hingga takdir mempertemukan kita di versi kita yang terbaik.",
            "kalau aku dilahirkan kembali, aku tetap akan terus menyayangimu"
        };
```

Terakhir, daemon akan terperangkap di dalam perulangan abadi yang tereksekusi setiap 10 detik. Di dalam putaran tersebut, program akan memilih satu kalimat secara acak, menuliskannya ke dalam file surat, lalu langsung memanggil utilitas Base64 untuk menyandikan isinya secara otomatis.

```c
while (1) {
            write_log("secret", "RUNNING");
            FILE *f = fopen("LoveLetter.txt", "w");
            if (f) {
                int rand_idx = rand() % 4;
                fprintf(f, "%s\n", kalimat[rand_idx]);
                fclose(f);
                write_log("secret", "SUCCESS");
            } else {
                write_log("secret", "ERROR");
            }

            write_log("surprise", "RUNNING");
            run_base64(0); 
            write_log("surprise", "SUCCESS");

            sleep(10);
        }
    } else {
        printf("Argumen tidak dikenali.\n");
    }

    return 0;
}
```

### Output

- **angel.c:**

<img width="618" height="118" alt="menjalankan_angel" src="https://github.com/user-attachments/assets/f784032d-b1c4-4958-b75e-d1e7eeb18390" />

- **-daemon:**

<img width="639" height="164" alt="angel_daemon" src="https://github.com/user-attachments/assets/23b0253b-a01d-410c-9ee0-bdcd11166eca" />

- **-decrypt:**

<img width="729" height="122" alt="angel_decrypt" src="https://github.com/user-attachments/assets/a7ace1a3-6b87-4caf-9dd9-9187a58971c1" />

- **-kill:**

<img width="726" height="163" alt="angel_kill" src="https://github.com/user-attachments/assets/8d090772-5783-4135-b330-ba3a9bf8c65a" />

- **LoveLetter:**

<img width="548" height="119" alt="Cat_LoveLetter" src="https://github.com/user-attachments/assets/c521a5c5-35c2-4e93-9b75-519bfc08385f" />

- **Ethereal.log:**

<img width="375" height="548" alt="ethereal_log" src="https://github.com/user-attachments/assets/b1df5356-0c8c-44d6-9999-b08e6d43d7f6" />

- **tree**

<img width="401" height="206" alt="tree" src="https://github.com/user-attachments/assets/172aabbe-a1eb-4525-a01c-2fe724fcb22a" />


---
