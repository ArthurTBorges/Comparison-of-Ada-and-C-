#include <iostream>
#include <type_traits>

// Template de classe com restricao via type_traits (C++17)
template <typename T>
class Acumulador {
    static_assert(std::is_arithmetic_v<T>, "T deve ser um tipo numerico");
    T soma;

public:
    explicit Acumulador(T inicial) : soma(inicial) {}

    void adicionar(T valor) {
        // Duck typing / two-phase lookup: operacao '+=' validada na instanciacao concreta
        soma += valor;
    }

    T total() const { return soma; }
};

// Recurso de C++17 sem equivalente direto em Ada: template variadico + fold expression
template <typename... Args>
auto somarTudo(Args... args) {
    if constexpr (sizeof...(args) == 0) {
        return 0;
    } else {
        return (args + ...); // Fold expression unaria a direita
    }
}

int main() {
    // CTAD (C++17): deducao automatica de argumentos de template de classe
    Acumulador accInt(0);
    accInt.adicionar(10);
    accInt.adicionar(25);

    Acumulador accDouble(0.0);
    accDouble.adicionar(12.5);

    std::cout << "Total Int: " << accInt.total() << '\n';
    std::cout << "Total Double: " << accDouble.total() << '\n';
    std::cout << "Soma Variadica: " << somarTudo(1, 2, 3, 4.5) << '\n';
}
