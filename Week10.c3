#include <stdio.h>
#include <stdlib.h>

int main() {
    int *arr1, *arr2;
    int n, i;

    printf("Enter number of elements: ");
    scanf("%d", &n);

    // Using malloc
    arr1 = (int*)malloc(n * sizeof(int));
    if(arr1 == NULL) {
        printf("Memory not allocated using malloc.\n");
        return 1;
    }

    // Using calloc
    arr2 = (int*)calloc(n, sizeof(int));
    if(arr2 == NULL) {
        printf("Memory not allocated using calloc.\n");
        free(arr1);
        return 1;
    }

    // Reading elements for malloc array
    printf("Enter %d elements for malloc array: ", n);
    for(i = 0; i < n; i++) {
        scanf("%d", &arr1[i]);
    }

    // Displaying malloc array
    printf("Array elements using malloc: ");
    for(i = 0; i < n; i++) {
        printf("%d ", arr1[i]);
    }
    printf("\n");

    // Displaying calloc array (initialized to 0)
    printf("Array elements using calloc: ");
    for(i = 0; i < n; i++) {
        printf("%d ", arr2[i]);
    }
    printf("\n");

    // Freeing allocated memory
    free(arr1);
    free(arr2);

    return 0;
}

