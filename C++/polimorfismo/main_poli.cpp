#include <iostream>
#include <memory>
#include <string>
#include <type_traits>
#include <variant>
#include <vector>

// 1. AD-HOC (Sobrecarga de funcoes resolvida em tempo de compilacao)
std::string formatar(int v)    { return "Int: " + std::to_string(v); }
std::string formatar(double v) { return "Double: " + std::to_string(v); }

// 2. INCLUSAO (Dinamico / Aberto: heranca, virtual, override, final e vtable)
class Sensor {
public:
    virtual ~Sensor() = default; // Destrutor virtual obrigatorio para polimorfismo
    virtual std::string nome() const = 0;
    virtual double ler() const = 0;
};

class Termometro final : public Sensor {
public:
    std::string nome() const override { return "Termometro"; }
    double ler() const override { return 25.4; }
};

class Termometro_mercurio final : public Sensor {
public:
    std::string nome() const override { return "Termometro_mercurio"; }
    double ler() const override { return 1013.2; }
};

void inspecionar(const Sensor& s) {
    // Chamada via referencia da base: despacho dinamico real via vtable
    std::cout << "[Inclusao/vtable] " << s.nome() << " -> " << formatar(s.ler()) << '\n';
}

// 3. BASEADO EM VALORES (Fechado / Sem heranca / Sem heap: std::variant)
struct LeituraTemp    { double graus; };
struct LeituraPressao { int hpa; };
using SensorValor = std::variant<LeituraTemp, LeituraPressao>;

// 4. PARAMETRICO (Estatico: template + if constexpr do C++17)
template <typename T>
void processar(const T& item) {
    if constexpr (std::is_base_of_v<Sensor, T>) {
        // Como T e o tipo concreto (ex.: Termometro final), o compilador pode resolver estaticamente
        std::cout << "[Estatico/template] " << item.nome() << " -> " << formatar(item.ler()) << '\n';
    } else if constexpr (std::is_same_v<T, SensorValor>) {
        // Despacho seguro sobre o variant sem alocacao dinamica
        std::visit([](const auto& dado) {
            using D = std::decay_t<decltype(dado)>;
            if constexpr (std::is_same_v<D, LeituraTemp>) {
                std::cout << "[Valor] " << formatar(dado.graus) << '\n';
            } else {
                std::cout << "[Valor] " << formatar(dado.hpa) << '\n';
            }
        }, item);
    }
}

int main() {
    // Polimorfismo de inclusao heterogeneo via ponteiro inteligente da classe base (vtable)
    std::vector<std::unique_ptr<Sensor>> sensores;
    sensores.push_back(std::make_unique<Termometro>());
    sensores.push_back(std::make_unique<Termometro_mercurio>());
    for (const auto& ptr : sensores) {
        inspecionar(*ptr);
    }

    // Polimorfismo baseado em valores alocado na stack
    SensorValor v1 = LeituraTemp{22.0};
    SensorValor v2 = LeituraPressao{1012};

    // Polimorfismo parametrico (template) integrando tipos concretos e variants
    processar(Termometro{});
    processar(v1);
    processar(v2);
}
