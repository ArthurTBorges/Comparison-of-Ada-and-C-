#include <iostream>
#include "operacoes.hpp"

int main() {
    operacoes::Medida m{21};
    std::cout << "Dobro de 21: " << operacoes::dobrar(m) << '\n';
    return 0;
}
