#include <malloc.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main(void) {
    mallopt(M_MMAP_THRESHOLD, 128 * 1024);
    printf("PID: %ld\n\n", (long)getpid());

    size_t small_size = 10 * 1024;
    printf("1. Requesting Small Allocation (%zu bytes)...\n", small_size);
    void *small_ptr = malloc(small_size);
    if (small_ptr == NULL) {
        perror("Small allocation failed");
        return 1;
    }
    printf("   Address: %p (Allocated via Heap/brk)\n\n", small_ptr);

    size_t large_size = 500 * 1024;
    printf("2. Requesting Large Allocation (%zu bytes)...\n", large_size);
    void *large_ptr = malloc(large_size);
    if (large_ptr == NULL) {
        perror("Large allocation failed");
        free(small_ptr);
        return 1;
    }
    printf("   Address: %p (Allocated via mmap)\n\n", large_ptr);

    puts("3. Freeing Small Allocation...");
    free(small_ptr);
    puts("4. Freeing Large Allocation...");
    free(large_ptr);
    return 0;
}
