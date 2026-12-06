#include <array>
#include <cstring>
#include <iostream>
#include <memory>
#include <string>
#include <utility>

int contar_chamada() {
    static int chamadas{0};
    return ++chamadas;
}

void exemplo(int entrada) {
    std::cout << "10. Strings\n";
    const char nome_c[] = "Ada";
    std::string nome{nome_c};
    std::cout << "Nome completo com +: " << (nome + " Lovelace") << '\n';
    nome += " Lovelace";
    const std::string& leitura = nome;
    const char* texto_c = leitura.c_str();
    std::cout << "Nome com +=, lido por c_str(): " << texto_c << '\n';
    std::cout << "size(): " << nome.size() << ", length(): " << nome.length()
              << ", primeiro caractere: " << nome[0]
              << ", segundo caractere: " << nome.at(1) << '\n';

    std::string dados_com_nulo("A\0B", 3);
    std::cout << "Com nulo interno, size(): " << dados_com_nulo.size()
              << ", strlen(): " << std::strlen(dados_com_nulo.c_str()) << '\n';

    std::cout << "\n11. Ponteiros e referencias\n";
    int valor{7};
    int* p = &valor;
    const int* somente_leitura = &valor;
    int* const fixo = &valor;
    const int* const fixo_somente_leitura = &valor;
    int& ref = valor;
    *p = 8;
    *fixo = 9;
    ref = 10;
    std::cout << "Valor: " << valor << ", pelos ponteiros de leitura: "
              << *somente_leitura << " e " << *fixo_somente_leitura << '\n';

    p = nullptr;
    std::cout << "Ponteiro nulo: " << (p == nullptr) << '\n';
    const std::string& temporaria = std::string("Ada");
    std::string&& origem = std::string("Texto movido");
    std::string movida = std::move(origem);
    std::cout << "Referencia ao temporario: " << temporaria
              << ", destino da movimentacao: " << movida << '\n';

    std::unique_ptr<int> exclusivo{new int(42)};
    std::unique_ptr<int> novo_dono = std::move(exclusivo);
    std::cout << "Posse transferida: " << *novo_dono
              << ", ponteiro original vazio: " << !exclusivo << '\n';

    auto compartilhado = std::make_shared<int>(20);
    std::weak_ptr<int> observador = compartilhado;
    if (auto acesso = observador.lock()) {
        std::cout << "Valor observado: " << *acesso << '\n';
    }
    compartilhado.reset();
    std::cout << "Observador expirou: " << observador.expired() << '\n';

    std::cout << "\n12. Variaveis e constantes\n";
    int total{0};
    std::cout << "Total inicial: " << total << '\n';
    total = 5;
    std::cout << "Total apos atribuicao: " << total << '\n';

    const int limite = entrada;
    constexpr int capacidade = 4;
    std::array<int, capacidade> dados{};
    int* destino = &dados[0];
    *destino = limite;
    destino = nullptr;
    auto copia = limite;
    const auto& leitura_limite = limite;

    std::cout << "Limite recebido: " << leitura_limite << ", copia: " << copia << '\n';
    std::cout << "Capacidade: " << dados.size() << ", primeiro elemento: " << dados[0]
              << ", destino nulo: " << (destino == nullptr) << '\n';
    std::cout << "Contador static na primeira chamada: " << contar_chamada() << '\n';
    std::cout << "Contador static na segunda chamada: " << contar_chamada() << '\n';
}

int main() {
    std::cout << std::boolalpha;
    exemplo(25);
}