#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    // 使用当前时间作为随机种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    std::uniform_int_distribution<int> distribution(100000, 999999); // 生成6位随机数
    
    int random_num = distribution(generator);
    return "swap_output_" + std::to_string(random_num) + extension;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_swap_to_file(T& a, T& b, const std::string& description = "") {
    // 交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 打开文件进行写入
    std::ofstream file(filename);
    if (file.is_open()) {
        if (!description.empty()) {
            file << "Description: " << description << std::endl;
        }
        file << "After swap:" << std::endl;
        file << "First value: " << a << std::endl;
        file << "Second value: " << b << std::endl;
        file.close();
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 示例1：交换两个整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    save_swap_to_file(x, y, "Integer swap example");
    std::cout << "After function call - x: " << x << ", y: " << y << std::endl << std::endl;

    // 示例2：交换两个浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    save_swap_to_file(a, b, "Double swap example");
    std::cout << "After function call - a: " << a << ", b: " << b << std::endl << std::endl;

    // 示例3：交换两个字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    save_swap_to_file(str1, str2, "String swap example");
    std::cout << "After function call - str1: " << str1 << ", str2: " << str2 << std::endl;

    return 0;
}