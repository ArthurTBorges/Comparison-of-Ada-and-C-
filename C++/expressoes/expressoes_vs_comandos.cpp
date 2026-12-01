#include <iostream>

int f() { return 3; }

int main() {
    int a, b;
    std::cout << "valor da atribuicao (a = b = 4): " << (a = b = 4) << "\n";
    if (int r = f(); r > 0) 
        std::cout << "if com inicializador: r = " << r << "\n";
    int k = [] { int t = 2; t *= 5; return t; }(); 
    std::cout << "bloco via lambda: " << k << "\n";
    std::cout << "ternario: " << (a > 0 ? "positivo" : "nao positivo") << "\n";
}
