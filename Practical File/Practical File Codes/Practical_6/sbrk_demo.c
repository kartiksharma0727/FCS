#include <stdint.h>
#include <stdio.h>
#include <unistd.h>

int main(void) {
    const intptr_t increment = 128 * 1024;
    void *start = sbrk(0);
    if (start == (void *)-1) {
        perror("sbrk");
        return 1;
    }
    printf("[START] Current Program Break: %p\n", start);

    void *previous = sbrk(increment);
    if (previous == (void *)-1) {
        perror("sbrk increase");
        return 1;
    }
    void *new_break = sbrk(0);
    printf("[AFTER sbrk(+128KB)]\n");
    printf("  Previous Break : %p\n", previous);
    printf("  New Break      : %p\n", new_break);
    printf("  Address Offset : %ld bytes\n",
           (long)((char *)new_break - (char *)previous));

    if (sbrk(-increment) == (void *)-1) {
        perror("sbrk restore");
        return 1;
    }
    printf("[RESTORED] Program Break: %p\n", sbrk(0));
    return 0;
}
