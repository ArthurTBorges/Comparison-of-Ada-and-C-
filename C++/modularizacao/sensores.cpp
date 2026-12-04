#include "sensores.hpp"

namespace {
    // Visibilidade restrita a esta unidade de traducao
    constexpr sensores::Temperatura OFFSET_KELVIN = 273.15;
}

namespace sensores {
    Temperatura celsius_para_kelvin(Temperatura c) {
        return c + OFFSET_KELVIN;
    }
}

namespace sensores::calibracao {
    Temperatura ajustar(Temperatura c, Temperatura desvio) {
        return c + desvio;
    }
}
