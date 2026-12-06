#include <iostream>
#include <string>

// 1. PARAMETROS FORMAIS E VALOR DEFAULT 
double calcularFrete(double peso, double distancia, double taxaExtra = 0.0) {
    return (peso * 1.5) + (distancia * 0.25) + taxaExtra;
}

// 2. MULTIPLOS VALORES DEFAULT 
std::string criarConexao(int porta = 8080, int timeout = 30, bool seguro = true) {
    return "Porta: " + std::to_string(porta) +
           " | Timeout: " + std::to_string(timeout) +
           " | TLS: " + (seguro ? "TRUE" : "FALSE");
}

int main() {
    
    double f1 = calcularFrete(10.0, 100.0);

    // Chamada posicional completa (C++17 nao possui argumentos nomeados nativos)
    double f2 = calcularFrete(10.0, 100.0, 15.0);

    std::cout << "[Posicional + Default] " << f1 << "\n";
    std::cout << "[Posicional Completa] " << f2 << "\n";

    // Para alterar apenas o segundo parametro, e preciso repetir o primeiro
    std::cout << "[Default Posicional] " << criarConexao(8080, 60) << "\n";

    return 0;
}