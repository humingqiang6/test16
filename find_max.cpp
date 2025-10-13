#include <iostream>
#include <vector>
#include <algorithm>
#include <fstream>
#include <string>
#include <random>

int main() {
    // Example array
    std::vector<int> arr = {3, 7, 2, 9, 1};

    // Find the maximum element
    int max_val = *std::max_element(arr.begin(), arr.end());

    // Generate a random filename
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    std::string filename = "max_result_" + std::to_string(dis(gen)) + ".txt";

    // Write the result to the file
    std::ofstream outFile(filename);
    if (outFile.is_open()) {
        outFile << "Maximum value in the array: " << max_val << std::endl;
        outFile.close();
        std::cout << "Maximum value " << max_val << " found and written to " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file for writing." << std::endl;
        return 1;
    }

    return 0;
}