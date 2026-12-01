#include <iostream>
#include <type_traits>

constexpr int quadrado(int n) { return n * n; }

int main() {
    int a, b;
    a = b = 0;                                 
    std::cout << "a = b = 0 -> a=" << a << " b=" << b << "\n";

    int x = 7;
    std::cout << "ternario: " << (x > 5 ? "grande" : "pequeno") << "\n";

    static_assert(std::is_same<decltype(x), int>::value, "decltype(x) e int");
    static_assert(std::is_same<decltype((x)), int&>::value, "decltype((x)) e int&");
    std::cout << "decltype((x)) e int&: verificado em tempo de compilacao\n";

    int arr[quadrado(3)];                        
    std::cout << "tamanho de arr = " << sizeof(arr) / sizeof(arr[0]) << "\n";

    int s{x + 1};                                                         
    std::cout << "s = " << s << "\n";

    auto dobro = [](auto v) { return v * 2; }; 
    std::cout << "dobro(21) = " << dobro(21) << ", dobro(1.5) = " << dobro(1.5) << "\n";
}
