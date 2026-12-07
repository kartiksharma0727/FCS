#include <stdio.h>
#include <stdlib.h>
#include <sys/types.h>
#include <unistd.h>

int main(void) {
    pid_t pid = fork();
    if (pid < 0) {
        perror("fork");
        return EXIT_FAILURE;
    }
    if (pid == 0) {
        puts("[CHILD] Replacing process image with 'ls -l'...");
        execlp("ls", "ls", "-l", (char *)NULL);
        perror("execlp");
        _exit(EXIT_FAILURE);
    }
    puts("[PARENT] Child spawned. Parent continuing execution...");
    return EXIT_SUCCESS;
}
