#include <stdio.h>

int main() {
    int arr[5] = {10, 20, 30, 40, 50};
    int *ptr;
    int i;

    ptr = arr; // pointer points to first element

    printf("Demonstrating Pointer Arithmetic:\n");

    for(i = 0; i < 5; i++) {
        printf("Value = %d, Address = %p\n", *ptr, ptr);
        ptr++; // move to next element
    }

    return 0;
}
