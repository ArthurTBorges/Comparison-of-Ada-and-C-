#include <array>
#include <climits>
#include <cstdint>
#include <iostream>
#include <string>
#include <tuple>
#include <vector>

struct Ponto {
    double x;
    double y;
};

union Dado {
    int inteiro;
    double real;
};

enum class Semaforo { vermelho, amarelo, verde };
enum class Estado : std::uint32_t { pronto = 1 };

int dobrar(int valor) {
    return 2 * valor;
}

void registrar(int valor) {
    std::cout << "registrar(int): " << valor << '\n';
}

void registrar(void* ponteiro) {
    std::cout << "registrar(void*), ponteiro nulo: "
              << (ponteiro == nullptr) << '\n';
}

int main() {
    std::cout << std::boolalpha << "7. Tipos primitivos\n";
    int quantidade{12};
    double medida{3.75};
    int parte_inteira = medida;
    // int invalido{medida}; // As chaves rejeitam essa conversao.
    bool ativo{};
    char letra{'A'};
    unsigned int unidades{3};

    std::cout << "Quantidade: " << quantidade << ", medida: " << medida
              << ", parte inteira: " << parte_inteira << '\n';
    std::cout << "Ativo: " << ativo << ", letra: " << letra
              << ", unidades: " << unidades << '\n';
    registrar(0);
    registrar(nullptr);

    std::cout << "\n8. Representacao dos tipos\n";
    alignas(double) char alinhado{'A'};
    struct Opcoes {
        unsigned int modo : 3;
    };
    Opcoes opcoes{5};
    std::vector<bool> bits{true, false};
    bool flag = bits[0];
    auto proxy = bits[0];
    bits[0] = false;

    std::cout << "sizeof(char): " << sizeof(char)
              << ", bits por byte: " << CHAR_BIT << '\n';
    std::cout << "sizeof(int): " << sizeof(int)
              << ", alignof(int): " << alignof(int) << '\n';
    std::cout << "Char declarado com alignas(double): " << alinhado
              << ", alinhamento solicitado: " << alignof(double) << '\n';
    std::cout << "Estado pronto: " << static_cast<std::uint32_t>(Estado::pronto)
              << ", campo de 3 bits: " << opcoes.modo << '\n';
    std::cout << "Copia do primeiro bit: " << flag
              << ", leitura atual pelo proxy: " << static_cast<bool>(proxy) << '\n';

    std::cout << "\n9. Tipos compostos\n";
    int notas[3]{7, 8, 9};
    int (&array_de_notas)[3] = notas;
    int* p = &notas[0];
    int& primeira = notas[0];
    primeira = dobrar(primeira);

    Ponto ponto{2.5, 4.0};
    double Ponto::* coord = &Ponto::x;
    Dado dado{};
    dado.inteiro = 42;

    std::array<int, 3> fixo{{7, 8, 9}};
    std::vector<int> a(10, 20);
    std::vector<int> b{10, 20};
    std::tuple<std::string, std::string, int> perfil{"Ada", "ada@example.com", 100};

    std::cout << "Primeira nota pelo ponteiro: " << *p
              << ", terceira pelo array: " << array_de_notas[2] << '\n';
    std::cout << "Ponto (" << ponto.*coord << ", " << ponto.y << ")\n";
    std::cout << "Uniao (membro inteiro): " << dado.inteiro
              << ", semaforo verde: " << static_cast<int>(Semaforo::verde) << '\n';
    std::cout << "std::array: " << fixo.size() << " elementos\n";
    std::cout << "vector(10, 20): " << a.size() << " elementos; primeiro: " << a[0] << '\n';
    std::cout << "vector{10, 20}: " << b.size() << " elementos: " << b[0] << ", " << b[1] << '\n';
    std::cout << "Tupla: " << std::get<0>(perfil) << ", " << std::get<1>(perfil)
              << ", " << std::get<2>(perfil) << '\n';
}