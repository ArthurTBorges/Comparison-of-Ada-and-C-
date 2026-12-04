#include <iostream>
#include <map>
#include <string>

constexpr int soma(int n) {
    int s = 0;
    for (int i = 1; i <= n; ++i) s += i;
    return s;
}
static_assert(soma(5) == 15, "soma(5) deve ser 15");

struct W {
    static inline int copias = 0, movimentos = 0;
    W() = default;
    W(const W&) { ++copias; }
    W(W&&) noexcept { ++movimentos; }
};
W cria() { W w; return w; }                      
W cria_move() { W w; return std::move(w); }    

int main() {
    std::map<std::string, int> m{{"a", 1}, {"b", 2}};
    for (const auto& p : m
        std::cout << p.first << "=" << p.second << " ";
    std::cout << "\n";

    std::string out;
    int n = 1;
    switch (n) {                                 
        case 1: out += "um ";  [[fallthrough]]; 
        case 2: out += "dois "; break;
        default: out += "outro ";
    }
    std::cout << "switch: " << out << "\n";

    std::cout << "soma(5) em compilacao = " << soma(5) << "\n";

    W a = cria();
    std::cout << "cria():      copias=" << W::copias << " movimentos=" << W::movimentos << "\n";
    W::copias = W::movimentos = 0;
    W b = cria_move();
    std::cout << "cria_move(): copias=" << W::copias << " movimentos=" << W::movimentos << "\n";
    (void)a; (void)b;
}
