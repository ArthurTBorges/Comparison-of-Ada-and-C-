#include <iostream>

struct RegistroGrande {
    int id;
    double valor;
};

// 1. MECANISMOS EXPLICITOS: Valor, Referencia (&) e Referencia Constante (const &)
void processarEscalares(int entrada, int& saida, int& alterar) {
    entrada += 1;           // Modifica apenas a copia local
    saida = entrada * 2;    // Altera o argumento original via referencia
    alterar += (entrada - 1);
}

// 2. PASSAGEM DE ESTRUTURAS 
void atualizarRegistro(RegistroGrande& reg) {
    reg.valor *= 1.1;
}

void lerRegistro(const RegistroGrande& reg) {
    // reg.valor = 0.0; // Erro de compilacao: protegido por const
    std::cout << "[Const Ref] Reg.Valor = " << reg.valor << "\n";
}

int main() {
    int a = 10, b = 0, c = 5;
    RegistroGrande r{1, 100.0};

    processarEscalares(a, b, c);
    std::cout << "[Valor] A = " << a << "\n";
    std::cout << "[Referencia] B = " << b << "\n";
    std::cout << "[Referencia In/Out] C = " << c << "\n";

    atualizarRegistro(r);
    lerRegistro(r);

    return 0;
}