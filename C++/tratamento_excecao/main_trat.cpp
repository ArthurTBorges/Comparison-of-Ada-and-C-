#include <iostream>
#include <stdexcept>
#include <string>
#include <variant>

// Guarda RAII: garante destruicao deterministica durante o stack unwinding
struct GuardaRecurso {
    int id;
    explicit GuardaRecurso(int id_) : id(id_) {
        std::cout << "[C++ RAII] Recurso adquirido, id: " << id << '\n';
    }
    ~GuardaRecurso() noexcept {
        std::cout << "[C++ RAII] Recurso liberado deterministicamente, id: " << id << '\n';
    }
};

// 1. Mecanismo nativo: throw / try / catch e repropagacao
double dividirExcecao(double a, double b) {
    if (b == 0.0) {
        throw std::invalid_argument("Divisor nao pode ser zero");
    }
    return a / b;
}

double dividirIntermediario(double a, double b) {
    GuardaRecurso guarda{1};
    try {
        return dividirExcecao(a, b);
    } catch (const std::exception&) {
        std::cout << "[C++] Log intermediario; repropagando excecao...\n";
        throw; // Repropaga preservando a excecao original
    }
}

// 2. Alternativa C++17 sem excecoes (noexcept + std::variant)
enum class Erro { DivisaoPorZero };
using ResultadoDiv = std::variant<double, Erro>;

ResultadoDiv dividirSemExcecao(double a, double b) noexcept {
    if (b == 0.0) {
        return Erro::DivisaoPorZero;
    }
    return a / b;
}

int main() {
    // Uso com excecao nativa + RAII + repropagacao
    try {
        std::cout << dividirIntermediario(10.0, 0.0) << '\n';
    } catch (const std::exception& e) {
        std::cout << "Erro capturado: " << e.what() << '\n';
    }

    // Uso sem excecao (sem heap e sem stack unwinding)
    ResultadoDiv res = dividirSemExcecao(10.0, 0.0);
    if (std::holds_alternative<double>(res)) {
        std::cout << "Valor: " << std::get<double>(res) << '\n';
    } else {
        std::cout << "Falha controlada sem excecao\n";
    }
}
