# C++11 e C++14 — strings, ponteiros, referências, variáveis e constantes

Este documento foi escrito com base em *Effective Modern C++*.

## 10. Strings

### Literais, arrays de caracteres e strings no estilo C

Um literal comum como `"Ada"` é um array de quatro elementos do tipo `const char`. Os três caracteres são seguidos pelo terminador nulo `'\0'`. Uma declaração como `const char nome[] = "Ada";` cria um array inicializado a partir do literal. Em contextos como `const char* p = nome;`, o array converte-se em ponteiro para seu primeiro elemento. O ponteiro guarda um endereço, e o terminador marca o fim da string para as rotinas que esperam uma sequência no estilo C. Uma referência ao array inteiro preserva o tamanho como parte do tipo. (Meyers, item 1, p. 15–17; N4140, [§2.14.5](https://timsong-cpp.github.io/cppwp/n4140/lex.string), [§4.2](https://timsong-cpp.github.io/cppwp/n4140/conv.array) e [§8.5.2](https://timsong-cpp.github.io/cppwp/n4140/dcl.init.string).)

### `std::string` e operações usuais

A classe `std::string`, disponível em `<string>`, é a especialização `std::basic_string<char>`. Um objeto desse tipo contém uma sequência de caracteres que pode ser copiada, modificada e concatenada. Meyers usa a classe como campo de objetos, como parâmetro de funções e como elemento de contêineres. (Meyers, itens 25, 41 e 42, p. 170–171, 283–285 e 292–294; N4140, [§21.2](https://timsong-cpp.github.io/cppwp/n4140/string.classes) e [§21.4](https://timsong-cpp.github.io/cppwp/n4140/basic.string).)

| Operação | Exemplo e efeito | Referência |
| --- | --- | --- |
| Construir a partir de literal | `std::string nome{"Ada"};` copia os caracteres que precedem o terminador. | Meyers, item 25, p. 170–171, para conversão de literal; N4140, [§21.4.2](https://timsong-cpp.github.io/cppwp/n4140/string.cons). |
| Obter comprimento | `nome.size()` e `nome.length()` devolvem a quantidade de elementos da string. Em texto UTF-8, isso conta unidades de código, em vez de caracteres percebidos pelo leitor. | Meyers, item 14, p. 95, para uso do comprimento em uma pré-condição; N4140, [§21.4.4](https://timsong-cpp.github.io/cppwp/n4140/string.capacity) e §2.14.5. |
| Acessar um elemento | `nome[0]` acessa o primeiro caractere de uma string não vazia. `nome.at(i)` verifica se `i < nome.size()` e lança `std::out_of_range` caso contrário. | Meyers, item 3, p. 28, para uso de índices; N4140, [§21.4.5](https://timsong-cpp.github.io/cppwp/n4140/string.access). |
| Concatenar | `nome + " Lovelace"` produz uma nova string. `nome += " Lovelace"` acrescenta o sufixo ao objeto existente. | Meyers, item 41, p. 284, para `operator+`; N4140, [§21.4.6.1](https://timsong-cpp.github.io/cppwp/n4140/string.op.append) e [§21.4.8.1](https://timsong-cpp.github.io/cppwp/n4140/string.op+). |
| Obter uma sequência para uma API C | `nome.c_str()` fornece um `const char*` terminado em nulo. A validade do ponteiro depende da vida da string e das operações subsequentes sobre ela. | N4140, §21.4 e [§21.4.7.1](https://timsong-cpp.github.io/cppwp/n4140/string.accessors). |
| Armazenar nulos internos | `std::string dados("A\0B", 3);` guarda três elementos. Uma API que procura o primeiro terminador, como `strlen(dados.c_str())`, enxerga comprimento 1. | N4140, §21.4.2, §21.4.4, §21.4.7.1 e [§21.7](https://timsong-cpp.github.io/cppwp/n4140/c.strings). |

### Passagem e custo de uma string

Para leitura, uma função pode receber `const std::string&`. Isso evita copiar uma string já existente, embora passar um literal ainda possa exigir a criação de uma `std::string` temporária. Para armazenar o argumento, receber por valor e mover o parâmetro para o membro é uma opção cujo custo depende do tipo, do argumento e do que a função faz. Meyers também descreve a *small string optimization* (SSO), usada por implementações para guardar strings curtas dentro do próprio objeto. Nesse caso, mover a string pode exigir copiar os caracteres desse armazenamento interno. (Meyers, itens 25, 29 e 41, p. 170–171, 205 e 281–290.)

## 11. Ponteiros e referências

### Ponteiros nativos

Um ponteiro `T*` pode designar um objeto do tipo apropriado. `&obj` obtém o endereço de um objeto comum e `*ptr` acessa o objeto apontado quando a indireção é válida. Um ponteiro também pode ser nulo ou ser redirecionado para outro objeto, se o próprio ponteiro for modificável. Use `nullptr` para expressar o valor nulo. Em uma sobrecarga entre `int` e `void*`, `0` seleciona a versão inteira, enquanto `nullptr` seleciona a versão de ponteiro. (Meyers, itens 1, 5 e 8, p. 12–13, 39 e 58–60; N4140, [§5.3.1](https://timsong-cpp.github.io/cppwp/n4140/expr.unary.op) e [§8.3.1](https://timsong-cpp.github.io/cppwp/n4140/dcl.ptr).)

| Declaração | Significado | Referência |
| --- | --- | --- |
| `int* p = &valor;` | Ponteiro modificável que permite alterar um `int` por meio de `*p`. | Meyers, item 1, p. 12–13; N4140, §8.3.1. |
| `const int* p = &valor;` | Ponteiro modificável que oferece acesso de leitura ao inteiro. | Meyers, item 1, p. 12–13; N4140, §8.3.1. |
| `int* const p = &valor;` | Ponteiro fixo que permite alterar o inteiro apontado. | Meyers, item 1, p. 14–15, para a distinção entre qualificadores; N4140, §8.3.1. |
| `const int* const p = &valor;` | Ponteiro fixo que oferece acesso de leitura ao inteiro. | Meyers, item 1, p. 14–15; N4140, §8.3.1. |

### Referências e tempo de vida

Uma referência deve ser vinculada a uma entidade quando inicializada, ressalvadas declarações que ainda não são definições e membros inicializados pelo construtor. Depois de vinculada, uma atribuição como `ref = outro;` altera o objeto referenciado, se permitido. Uma referência pode ficar pendente se a entidade referenciada deixar de existir. O exemplo de Meyers em que uma função devolve uma referência a uma variável local ilustra esse erro. (Meyers, itens 1 e 3, p. 11–12 e 29; N4140, [§8.3.2](https://timsong-cpp.github.io/cppwp/n4140/dcl.ref) e [§3.8](https://timsong-cpp.github.io/cppwp/n4140/basic.life).)

| Forma | Comportamento | Referência |
| --- | --- | --- |
| `T&` | Referência lvalue. Na forma `int& ref = valor;`, permite acessar e modificar o mesmo inteiro pelo nome `ref`. | Meyers, item 1, p. 11–12; N4140, [§8.5.3](https://timsong-cpp.github.io/cppwp/n4140/dcl.init.ref). |
| `const T&` | Referência lvalue que oferece acesso de leitura. Também pode ligar-se a temporários compatíveis. Uma variável local como `const std::string& s = std::string("Ada");` estende a vida do temporário até o fim da vida de `s`. | Meyers, item 25, p. 170–171, para ligação a temporários em parâmetros; N4140, §8.5.3 e [§12.2](https://timsong-cpp.github.io/cppwp/n4140/class.temporary). |
| `T&&` com tipo fixo | Referência rvalue, usada para designar valores que podem ser aproveitados em operações de movimento. Uma expressão formada pelo nome de uma variável desse tipo é um lvalue. `std::move` realiza uma conversão de categoria que permite selecionar uma operação de movimento quando disponível. | Meyers, itens 23 e 24, p. 158–164. |
| `T&&` em `template<class T> void f(T&& x)` | Quando `T` é deduzido nesse contexto, trata-se de uma referência de encaminhamento. Pode receber lvalues e rvalues. As regras de colapso produzem `&` se uma das referências combinadas for `&`; a combinação de duas `&&` produz `&&`. `std::forward<T>(x)` preserva a categoria recebida nesse padrão. | Meyers, itens 23, 24 e 28, p. 161–162, 164–168 e 197–203. |

### Posse e ponteiros inteligentes

| Tipo | Responsabilidade | Referência |
| --- | --- | --- |
| `std::unique_ptr<T>` | Posse exclusiva. Pode transferir posse por movimento e executa seu deleter quando libera o recurso. | Meyers, item 18, p. 118–120. |
| `std::shared_ptr<T>` | Posse compartilhada. Quando o último proprietário libera a posse, o recurso é destruído conforme o deleter associado. Criar dois controles independentes a partir do mesmo ponteiro bruto pode causar dupla destruição. | Meyers, item 19, p. 125–126 e 128–130. |
| `std::weak_ptr<T>` | Observa um recurso gerenciado por `shared_ptr` sem prolongar sua vida. `lock()` devolve um `shared_ptr` que compartilha a posse se o recurso ainda existir, ou um `shared_ptr` vazio. | Meyers, item 20, p. 134–136. |

As funções `std::make_shared` (C++11) e `std::make_unique` (C++14) constroem o objeto gerenciado e devolvem o ponteiro inteligente correspondente. Meyers compara essas funções com a construção direta a partir de `new` e discute casos em que a construção direta é necessária, como o fornecimento de um deleter personalizado. (Meyers, item 21, p. 139–144.)

## 12. Variáveis e constantes

### Declaração, inicialização e atribuição

Uma definição de variável como `int total{0};` dá nome e tipo ao objeto e estabelece seu valor inicial. A instrução posterior `total = 5;` atribui um valor ao objeto existente. Na declaração `int total = 0;`, o sinal `=` integra a sintaxe de inicialização. As formas com chaves e parênteses podem selecionar construtores diferentes para tipos de classe. A inicialização com chaves também rejeita conversões de estreitamento, como `int x{2.5};`. (Meyers, item 7, p. 49–52 e 55–56; N4140, [§8.5](https://timsong-cpp.github.io/cppwp/n4140/dcl.init) e [§8.5.4](https://timsong-cpp.github.io/cppwp/n4140/dcl.init.list).)

A forma `int total;` declarada como variável local comum deixa o valor indeterminado. Use uma inicialização explícita quando precisar ler o valor antes de qualquer atribuição. Com `auto total = 0;`, o compilador deduz `int` a partir do inicializador. Na dedução por valor, `auto copia = origem;` descarta um `const` de nível superior de `origem`. Já `const auto& leitura = origem;` declara uma referência com acesso de leitura. (Meyers, itens 1, 2 e 5, p. 14–15, 19–20 e 37–38; N4140, §8.5 e [§7.1.6.4](https://timsong-cpp.github.io/cppwp/n4140/dcl.spec.auto).)

### Escopo e duração do armazenamento

O escopo determina onde um nome pode ser encontrado. A duração do armazenamento determina por quanto tempo o armazenamento está disponível. Por exemplo, uma variável `static` declarada dentro de uma função tem nome de escopo local e armazenamento estático. Meyers usa essa distinção para explicar por que lambdas podem depender de objetos com armazenamento estático sem capturá-los. (Meyers, item 31, p. 223–224; N4140, [§3.3](https://timsong-cpp.github.io/cppwp/n4140/basic.scope) e [§3.7](https://timsong-cpp.github.io/cppwp/n4140/basic.stc).)

| Duração | Exemplo e efeito | Referência |
| --- | --- | --- |
| Automática | `int i{0};` em um bloco comum. O armazenamento dura até a saída do bloco. | N4140, [§3.7.3](https://timsong-cpp.github.io/cppwp/n4140/basic.stc.auto). |
| Estática | `static int chamadas{0};` em uma função. A variável conserva seu estado entre chamadas. | Meyers, item 31, p. 223–224; N4140, [§3.7.1](https://timsong-cpp.github.io/cppwp/n4140/basic.stc.static) e [§6.7](https://timsong-cpp.github.io/cppwp/n4140/stmt.dcl). |
| Por thread | `thread_local int chamadas{0};` fornece uma instância distinta por thread. | N4140, [§3.7.2](https://timsong-cpp.github.io/cppwp/n4140/basic.stc.thread). |
| Dinâmica | Um objeto criado por `new` tem duração dinâmica. O objeto gerenciado por um ponteiro inteligente pode ter vida diferente da variável que guarda esse ponteiro. | Meyers, itens 18–20, p. 118–120, 125–126 e 134–136; N4140, [§3.7.4](https://timsong-cpp.github.io/cppwp/n4140/basic.stc.dynamic). |

### Literais, `const` e `constexpr`

- **Literal.** Uma expressão como `42` ou `true` escreve um valor diretamente no código. (N4140, [§2.14](https://timsong-cpp.github.io/cppwp/n4140/lex.literal); Meyers, item 7, p. 49–51, para exemplos de inicialização com literais.)
- **Objeto `const`.** Seu valor não pode ser alterado após a inicialização. O valor inicial pode vir de uma operação executada em tempo de execução, como `const int limite = ler_limite();`. Um inteiro `const` inicializado com uma expressão constante pode ser usado em contextos que exigem uma constante integral, respeitadas as regras de expressão constante. (Meyers, item 15, p. 97–99; N4140, [§7.1.6.1](https://timsong-cpp.github.io/cppwp/n4140/dcl.type.cv) e [§5.19](https://timsong-cpp.github.io/cppwp/n4140/expr.const).)
- **Variável `constexpr`.** Para uma variável de tipo objeto, a declaração exige tipo literal e inicialização adequada para avaliação constante. `constexpr int capacidade = 16;` permite usar `capacidade` em um contexto como `std::array<int, capacidade>`. (Meyers, item 15, p. 97–99; N4140, [§7.1.5](https://timsong-cpp.github.io/cppwp/n4140/dcl.constexpr).)
- **Função `constexpr`.** Uma chamada pode produzir um resultado utilizável como expressão constante quando os argumentos e a avaliação satisfazem as regras correspondentes. A mesma função pode executar em tempo de execução quando chamada com dados lidos durante o programa. Meyers mostra como o C++14 permite corpos mais flexíveis que o C++11. (Meyers, item 15, p. 99–102; N4140, §7.1.5 e §5.19.)

```cpp
#include <array>
#include <string>

void exemplo(int entrada) {
    std::string nome = "Ada";            // item 25, p. 170–171
    nome += " Lovelace";                  // N4140, §21.4.6.1
    const std::string& leitura = nome;    // item 25, p. 170–171
    const char* texto_c = leitura.c_str(); // N4140, §21.4.7.1

    const int limite = entrada;          // item 15, p. 97–99
    constexpr int capacidade = 4;         // item 15, p. 97–99
    std::array<int, capacidade> dados{};
    int* destino = &dados[0];             // item 1, p. 12–13
    *destino = limite;
    destino = nullptr;                    // item 8, p. 58–60

    (void)texto_c;
}
```

## Referências bibliográficas

- MEYERS, Scott. *Effective Modern C++: 42 specific ways to improve your use of C++11 and C++14*. 1. ed. Sebastopol: O’Reilly Media, 2015. ISBN 978-1-491-90399-5. A ficha do exemplar registra a primeira edição em novembro de 2014 e o copyright em 2015.
- ISO/IEC JTC 1/SC 22/WG 21. *Working Draft, Standard for Programming Language C++*. Documento N4140, 2014. [Índice da versão consultável por seção](https://timsong-cpp.github.io/cppwp/n4140/).

## Uso de I.A.

O ChatGpt foi utilizado para revisão ortográfica, de coesão e corência, e como agente de formatação do texto. Não foi utilizado como fonte de consulta para informações do texto
