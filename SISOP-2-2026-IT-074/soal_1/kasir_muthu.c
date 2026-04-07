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
