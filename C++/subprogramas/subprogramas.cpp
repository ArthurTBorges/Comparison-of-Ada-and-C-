#include <iostream>
#include <string>
#include <utility>
#include <vector>

void incrementa(int& x, int passo = 1) { x += passo; } 
void por_valor(int x) { x += 100; }                       
void por_ponteiro(int* x) { if (x) *x += 1; }     
void divide(int a, int b, int& q, int& r) { q = a / b; r = a % b; }

int quadrado(int x) { return x * x; }

struct Lista {
    std::vector<std::string> nomes;
    void add(std::string n) { nomes.push_back(std::move(n)); } 
};

int main() {
    int v = 10;
    incrementa(v);          std::cout << "incrementa(v): " << v << "\n";
    incrementa(v, 5);       std::cout << "incrementa(v, 5): " << v << "\n";
    por_valor(v);           std::cout << "por_valor nao altera v: " << v << "\n";
    por_ponteiro(&v);       std::cout << "por_ponteiro: " << v << "\n";
    int q, r; divide(17, 5, q, r);
    std::cout << "17/5 = " << q << " resto " << r << "\n";

    int (*f)(int) = quadrado;                      
    std::cout << "f(6) = " << f(6) << "\n";

    int base = 3;
    auto soma_base = [base](int x) { return x + base; };   
    base = 100;
    std::cout << "lambda (base capturada = 3) -> " << soma_base(1) << "\n";

    Lista l; std::string n = "Ana"; l.add(n); l.add("Bia");
    std::cout << "nomes: " << l.nomes.size() << "\n";
}
