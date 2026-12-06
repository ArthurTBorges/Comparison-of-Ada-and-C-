#include <iostream>
#include <functional>
#include <string>

int somar(int a, int b) { return a + b; }
int multiplicar(int a, int b) { return a * b; }

// 1. FUNCAO DE ORDEM SUPERIOR 
void executarEExibir(const std::function<int(int, int)>& op, int v1, int v2, const std::string& nome) {
    std::cout << "[" << nome << "] Resultado = " << op(v1, v2) << "\n";
}

int main() {
    // 2. PONTEIRO DE FUNCAO CLASSICO
    executarEExibir(somar, 5, 7, "Funcao Somar");
    executarEExibir(multiplicar, 5, 7, "Funcao Multiplicar");

    // 3. EXPRESSAO LAMBDA E CLOSURE (Captura explicita do escopo externo)
    int fator = 10;
    auto escalar = [fator](int x, int y) -> int {
        return (x + y) * fator;
    };

    executarEExibir(escalar, 3, 4, "Lambda/Closure");

    return 0;
}