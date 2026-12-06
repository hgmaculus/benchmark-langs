#include <stdio.h>
#include <stdlib.h>

/**
 * c_test_malloc pushing and popping 1 million integers to and from a pre-allocated array
 */
int main() {
    int capacity = 1000000;
    int size = 0;
    int *test_array = (int *)malloc(capacity * sizeof(int));

    if (test_array == NULL) {
        fprintf(stderr, "Error allocating memory\n");
        return 1;
    }

    printf("Adding 1 million integers to the array...\n");
    for (int i = 0; i < 1000000; i++) {
        test_array[size++] = i;
    }
    printf("Finished adding integers to the array.\n");

    //printf("Current value : %d\n", test_array[1000]);

    printf("Removing 1 million integers from the array...\n");
    for (int i = 0; i < 1000000; i++) {
        if (size > 0) {
            size--;
        }
    }
    printf("Finished removing integers from the array.\n");

    free(test_array);
    return 0;
}
