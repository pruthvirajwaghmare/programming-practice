#include <iostream>
template <typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}
int main() {
    int a = 5, b = 9;
    swapValues(a, b);
    std::cout << "a = " << a << ", b = " << b << '\n';
}
