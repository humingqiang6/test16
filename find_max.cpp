#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <fstream>

int main() {
    // Create a sample array
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 5};

    // Find the maximum element
    int max_element = *std::max_element(arr.begin(), arr.end());

    // Generate a random filename
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    std::string filename = "/workspace/max_result_" + std::to_string(dis(gen)) + ".txt";

    // Write the result to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Maximum element in the array: " << max_element << std::endl;
        file.close();
        std::cout << "Result saved to " << filename << std::endl;
    } else {
        std::cerr << "Could not open file for writing!" << std::endl;
        return 1;
    }

    return 0;
}