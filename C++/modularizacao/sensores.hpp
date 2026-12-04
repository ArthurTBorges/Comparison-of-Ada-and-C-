#ifndef SENSORES_HPP
#define SENSORES_HPP

namespace sensores {
    using Temperatura = double;
    Temperatura celsius_para_kelvin(Temperatura c);
}

// Sintaxe de namespace aninhado introduzida no C++17
namespace sensores::calibracao {
    Temperatura ajustar(Temperatura c, Temperatura desvio);
}

#endif
