#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    // 使用当前时间作为随机种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    
    // 生成随机数作为文件名的一部分
    std::uniform_int_distribution<int> distribution(100000, 999999);
    int randomNum = distribution(generator);
    
    return "swap_output_" + std::to_string(randomNum) + extension;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapToFile(T& a, T& b, const std::string& description = "") {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string fileName = generateRandomFileName(".txt");
    
    // 打开文件并写入交换后的值
    std::ofstream outFile(fileName);
    if (outFile.is_open()) {
        if (!description.empty()) {
            outFile << "Description: " << description << std::endl;
        }
        outFile << "After swap:" << std::endl;
        outFile << "First value: " << a << std::endl;
        outFile << "Second value: " << b << std::endl;
        outFile.close();
        
        std::cout << "Values swapped and saved to file: " << fileName << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << fileName << " for writing." << std::endl;
    }
}

// 示例使用
int main() {
    // 示例1: 整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    saveSwapToFile(x, y, "Integer swap example");
    std::cout << "After function call - x: " << x << ", y: " << y << std::endl << std::endl;
    
    // 示例2: 浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    saveSwapToFile(a, b, "Double swap example");
    std::cout << "After function call - a: " << a << ", b: " << b << std::endl << std::endl;
    
    // 示例3: 字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    saveSwapToFile(str1, str2, "String swap example");
    std::cout << "After function call - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    return 0;
}