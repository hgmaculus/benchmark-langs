#include <iostream>
#include <vector>

/**
 * cpp_test_vector pushing and popping 1 million integers to and from a vector
 */
int main() {
    std::vector<int> test_vector;

    std::ios::sync_with_stdio(false);
    test_vector.reserve(1000000); // Reserve space for 1 million integers to avoid reallocations
    
    std::cout << "Adding 1 million integers to the vector...\n";
    for (int i = 0; i < 1000000; i++) {
        test_vector.push_back(i);
    }
    std::cout << "Finished adding integers to the vector.\n";

    std::cout << "Removing 1 million integers from the vector...\n";
    for (int i = 0; i < 1000000; i++) {
        test_vector.pop_back();
    }
    std::cout << "Finished removing integers from the vector.\n";

    return 0;
}
