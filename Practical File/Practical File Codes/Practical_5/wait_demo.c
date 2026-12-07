#include <stdio.h>
#include <stdlib.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>

int main(void) {
    int status;
    pid_t pid = fork();
    if (pid < 0) {
        perror("fork");
        return EXIT_FAILURE;
    }
    if (pid == 0) {
        puts("[CHILD] Working... sleeping for 2 seconds.");
        sleep(2);
        puts("[CHILD] Exiting with status code 42.");
        _exit(42);
    }
    printf("[PARENT] Waiting for child (PID: %ld) to complete...\n", (long)pid);
    pid_t finished = wait(&status);
    if (finished == -1) {
        perror("wait");
        return EXIT_FAILURE;
    }
    if (WIFEXITED(status)) {
        printf("[PARENT] Child PID %ld finished normally with exit code: %d\n",
               (long)finished, WEXITSTATUS(status));
    }
    return EXIT_SUCCESS;
}
