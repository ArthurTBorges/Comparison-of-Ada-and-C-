// Gerenciamento de memoria em C++: RAII com unique_ptr, shared_ptr e weak_ptr.
#include <iostream>
#include <memory>

struct Recurso {
    int id;
    explicit Recurso(int i) : id(i) { std::cout << "  Recurso " << id << " criado\n"; }
    ~Recurso() { std::cout << "  Recurso " << id << " destruido\n"; }
};

int main() {
    std::cout << "sizeof(void*)                  = " << sizeof(void*) << "\n";
    std::cout << "sizeof(unique_ptr<Recurso>)    = " << sizeof(std::unique_ptr<Recurso>) << "\n";
    std::cout << "sizeof(shared_ptr<Recurso>)    = " << sizeof(std::shared_ptr<Recurso>) << "\n";

    std::cout << "unique_ptr:\n";
    {
        auto u = std::make_unique<Recurso>(1);
        auto u2 = std::move(u);                    
        std::cout << "  u nulo apos move? " << (u == nullptr) << "\n";
    }                                              
    std::cout << "shared_ptr e weak_ptr:\n";
    auto s1 = std::make_shared<Recurso>(2);
    {
        auto s2 = s1;
        std::cout << "  use_count = " << s1.use_count() << "\n";
    }
    std::cout << "  use_count = " << s1.use_count() << "\n";
    std::weak_ptr<Recurso> w = s1;
    std::cout << "  expirou antes do reset? " << w.expired() << "\n";
    s1.reset();
    std::cout << "  expirou depois do reset? " << w.expired() << "\n";
}
