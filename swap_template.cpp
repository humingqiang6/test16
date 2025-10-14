#include <iostream>
#include <utility> // Required for std::swap

// Template function to swap two variables
template<typename T>
void my_swap(T& a, T& b) {
    T temp = std::move(a);
    a = std::move(b);
    b = std::move(temp);
}

int main() {
    int x = 5, y = 10;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    my_swap(x, y);
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;

    double m = 3.14, n = 2.71;
    std::cout << "Before swap: m = " << m << ", n = " << n << std::endl;
    my_swap(m, n);
    std::cout << "After swap: m = " << m << ", n = " << n << std::endl;

    return 0;
}