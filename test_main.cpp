#include <iostream>

// Simple test to verify functionality
int test_function() {
    std::cout << "Running test..." << std::endl;
    return 0; // Success
}

int main() {
    int result = test_function();
    if (result == 0) {
        std::cout << "Test passed!" << std::endl;
        return 0;
    } else {
        std::cout << "Test failed!" << std::endl;
        return 1;
    }
}