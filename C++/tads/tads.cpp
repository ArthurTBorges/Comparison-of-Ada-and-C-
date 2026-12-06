#include <iostream>

// 1. DEFINICAO DO TAD VIA CLASSE (Encapsulamento + Construtores + Controle de Copia)
class Cofre {
private:
    double saldo; // Representacao interna oculta

public:
    // Construtor garante a invariante inicial (saldo nunca negativo)
    explicit Cofre(double saldoInicial)
        : saldo(saldoInicial >= 0.0 ? saldoInicial : 0.0) {}

    // Bloqueio explicito de copia (equivalente ao 'limited private' de Ada)
    Cofre(const Cofre&) = delete;
    Cofre& operator=(const Cofre&) = delete;

    void depositar(double valor) {
        if (valor > 0.0) {
            saldo += valor;
        }
    }

    bool sacar(double valor) {
        if (valor > 0.0 && saldo >= valor) {
            saldo -= valor;
            return true;
        }
        return false;
    }

    double consultarSaldo() const {
        return saldo;
    }
};

int main() {
    Cofre meuCofre(200.0);
    meuCofre.depositar(50.0);
    bool sucesso = meuCofre.sacar(80.0);

    // meuCofre.saldo = 9999.0; // Erro de compilacao: membro privado!
    std::cout << "[Saque Validado] " << (sucesso ? "TRUE" : "FALSE") << "\n";
    std::cout << "[Saldo Protegido] " << meuCofre.consultarSaldo() << "\n";

    return 0;
}