#include <iostream>
#include "sensores.hpp"

int main() {
    sensores::Temperatura temp_c = 25.0;
    sensores::Temperatura temp_ajust = sensores::calibracao::ajustar(temp_c, -0.5);
    sensores::Temperatura temp_k = sensores::celsius_para_kelvin(temp_ajust);
    std::cout << "Kelvin: " << temp_k << '\n';
    return 0;
}
