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
