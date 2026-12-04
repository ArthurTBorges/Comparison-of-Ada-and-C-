#include <iostream>

struct Ponto {
    double x, y;

    // 1. Sobrecarga de metodos (por aridade e por qualificador const)
    void mover(double dx) { x += dx; }
    void mover(double dx, double dy) { x += dx; y += dy; }

    void descrever() {
        std::cout << "Ponto mutavel: (" << x << ", " << y << ")\n";
    }
    void descrever() const {
        std::cout << "Ponto const: (" << x << ", " << y << ")\n";
    }

    // 2. Sobrecarga de operador (+)
    Ponto operator+(const Ponto& outro) const {
        return {x + outro.x, y + outro.y};
    }
};

// 3. Sobrecarga de funcoes livres (C++ ignora o tipo de retorno na resolucao)
void exibir(int n) {
    std::cout << "Int: " << n << '\n';
}

void exibir(double v) {
    std::cout << "Double: " << v << '\n';
}

void exibir(const Ponto& p) {
    std::cout << "Ponto: (" << p.x << ", " << p.y << ")\n";
}

int main() {
    Ponto p1{1.0, 2.0};
    const Ponto p2{3.0, 4.0};

    p1.mover(5.0);       // Chama mover(double)
    p1.descrever();      // Chama descrever() nao-const
    p2.descrever();      // Chama descrever() const

    exibir(42);          // Chama exibir(int)
    exibir('A');         // Promocao implicita char -> int (chama exibir(int))
    exibir(3.5f);        // Promocao implicita float -> double (chama exibir(double))
    exibir(p1 + p2);     // Usa operator+ e chama exibir(const Ponto&)
}
