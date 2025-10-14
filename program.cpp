#include <iostream>
#include <vector>
#include <algorithm>
#include <string>
#include <fstream> // для работы с файлами
#include <cstdlib> // для функций rand и system
#include <ctime>   // для функции time

int main() {
    // Инициализируем генератор случайных чисел
    std::srand(static_cast<unsigned int>(std::time(0)));

    // Создаем массив с произвольными значениями для примера
    std::vector<int> numbers = {3, 7, 2, 9, 1};

    // Находим максимальное значение
    int max_val = *std::max_element(numbers.begin(), numbers.end());

    // Генерируем случайное имя файла
    // Обычно это делается более надежно, но для примера подойдет простое число
    std::string filename = "max_result_" + std::to_string(std::rand()) + ".txt";

    // Открываем файл для записи
    std::ofstream file(filename);

    // Записываем результат в файл
    if (file.is_open()) {
        file << "Максимальное число в массиве: " << max_val << std::endl;
        file.close();
        std::cout << "Результат записан в файл: " << filename << std::endl;
    } else {
        std::cerr << "Ошибка: невозможно открыть файл для записи." << std::endl;
        return 1;
    }

    return 0;
}