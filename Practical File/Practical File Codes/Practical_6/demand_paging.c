#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int main(void) {
    printf("Process PID: %ld\n", (long)getpid());
    printf("Press ENTER to allocate virtual memory...");
    getchar();

    size_t size = 100 * 1024 * 1024;
    char *buffer = malloc(size);
    if (buffer == NULL) {
        perror("malloc");
        return 1;
    }
    puts("[MALLOC COMPLETE] Allocated 100MB Virtual Memory.");
    printf("Press ENTER to touch physical memory (trigger page faults)...");
    getchar();

    memset(buffer, 'A', size);
    puts("[TOUCH COMPLETE] Written to 100MB Physical Memory.");
    printf("Press ENTER to exit...");
    getchar();
    free(buffer);
    return 0;
}
