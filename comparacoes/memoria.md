# Gerenciamento de memória: Ada × C++

**Status dos experimentos:** C++ compilado e executado (g++ 13.3.0, ver `experimentos/resultados-cpp.txt`). Ada **ainda não compilado**: o grupo deve rodar `linguagem-historica/memoria/memoria.adb` e registrar a saída.

## Como cada linguagem trata o conceito

| | Ada | C++ |
|---|---|---|
| Mecanismo central | Tipos *access* ligados a um *storage pool*; objetos locais governados por *masters* | RAII: o objeto dono libera o recurso no destrutor; *smart pointers* da biblioteca padrão |
| Ponteiros | *Access values*; *pool-specific* (só apontam para o pool) ou *general access* (`all`/`constant`, podem apontar objetos `aliased`) [RM 3.10] | Ponteiros brutos, `unique_ptr`, `shared_ptr`, `weak_ptr` [Meyers, Cap. 4] |
| Liberação | `Ada.Unchecked_Deallocation` devolve o armazenamento ao pool; o objeto é finalizado antes [RM 7.6.1, 13.11] | `delete` (manual) ou destrutor do smart pointer [Meyers, Itens 18-19] |
| Garbage collector | Permitido, mas não exigido [RM 4.8, nota 27] | Não há (a biblioteca oferece contagem de referências com `shared_ptr`) |
| Referências pendentes | Regras de acessibilidade: o objeto designado não pode ser mais profundo que o tipo access [RM 3.10.2]; violações dinâmicas levantam `Program_Error` [RM 4.8] | Responsabilidade do programador; `weak_ptr` permite detectar objeto destruído (`expired`) [Meyers, Item 20] |
| Controle fino | `Root_Storage_Pool` permite definir pools próprios; `Storage_Size` por tipo [RM 13.11] | `operator new/delete` próprios e deletores personalizados [Meyers, Itens 18 e 21] |

## Mecanismo → decisão de projeto → vantagem → desvantagem → trade-off

- **Ada.** Cada tipo access tem um pool e as regras de acessibilidade são parte da linguagem. *Decisão:* prevenir erros de memória por regras estáticas e dar previsibilidade de alocação. *Vantagem:* referências pendentes são barradas em compilação na maior parte dos casos e pools permitem alocação previsível. *Desvantagem:* mais conceitos (pools, níveis de acessibilidade, `aliased`) e saídas inseguras (`Unchecked_Deallocation`, `Unchecked_Access`) ainda existem. *Trade-off:* segurança e previsibilidade contra curva de aprendizado e verbosidade.
- **C++.** A posse é expressa por tipos da biblioteca. *Decisão:* manter ponteiros brutos por compatibilidade e controle e oferecer abstrações sem custo extra. *Vantagem:* `unique_ptr` tem, por padrão, o mesmo tamanho e as mesmas instruções de um ponteiro bruto [Meyers, Item 18]; o experimento mediu 8 bytes contra 8 bytes. `shared_ptr` ocupa o dobro (16 bytes) por causa do bloco de controle [Meyers, Item 19]. *Desvantagem:* nada impede o uso de ponteiros brutos e o compilador não rejeita referências pendentes. *Trade-off:* desempenho e flexibilidade contra a necessidade de disciplina do programador.

## Quem assume a responsabilidade
Em Ada, parte da responsabilidade vai para o **compilador** (acessibilidade) e para a **linguagem** (finalização); em C++, vai para o **programador**, apoiado por tipos de biblioteca.

## Fontes
Ada RM 2012 (com COR.1:2016): 3.10, 3.10.2, 4.8, 7.6.1, 13.11. Meyers, *Effective Modern C++*: Cap. 4 (Itens 18 a 22).
**A verificar pelo grupo:** a lista de formas de criação de objetos em Ada (RM 3.1) e o comportamento exato de `Unchecked_Access`.
