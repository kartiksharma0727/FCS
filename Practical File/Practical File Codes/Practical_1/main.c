#include <stdio.h>
#include "calc.h"

int main(void) {
    int sum = add(3, 4);
    int difference = sub(3, 2);
    int product = mul(3, 2);

    puts("Welcome to main");
    printf("sum is %d\n", sum);
    printf("sub is %d\n", difference);
    printf("mul is %d\n", product);
    return 0;
}
