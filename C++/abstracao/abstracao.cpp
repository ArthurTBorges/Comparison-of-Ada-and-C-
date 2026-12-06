#include <iostream>
#include <string>

// 1. ABSTRACAO DE DADOS (Struct)
struct Coordenada {
    double x;
    double y;
};

// 2. ABSTRACAO DE PROCESSO (Funcoes livres ou metodos membros)
void deslocar(Coordenada& c, double dx, double dy) {
    c.x += dx;
    c.y += dy;
}

std::string formatarCoordenada(const Coordenada& c) {
    return "(" + std::to_string(c.x) + ", " + std::to_string(c.y) + ")";
}

int main() {
    Coordenada ponto{2.0, 3.0};
    std::cout << "[Estado Inicial] " << formatarCoordenada(ponto) << "\n";

    deslocar(ponto, 4.5, -1.5);
    std::cout << "[Apos Abstracao Processo] " << formatarCoordenada(ponto) << "\n";

    return 0;
}