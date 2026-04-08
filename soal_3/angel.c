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
