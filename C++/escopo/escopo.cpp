#include <iostream>

int main() {
    int x = 10;
    std::cout << "Externo antes: " << x << '\n';

    {
        int x = 20;
        std::cout << "Interno: " << x << '\n';
    }

    std::cout << "Externo depois: " << x << '\n';
    return 0;
}
