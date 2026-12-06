# C++11 e C++14 — tipos primitivos, representação dos tipos e tipos compostos

Este documento foi escrito com base em *Effective Modern C++*, de Scott Meyers.

## 7. Tipos primitivos

Em C++, o termo técnico para esta categoria é **tipos fundamentais**. Ela abrange tipos integrais, tipos de ponto flutuante, `void` e `std::nullptr_t`. Os tipos integrais e os de ponto flutuante formam os **tipos aritméticos**. Meyers aplica essa distinção ao discutir inicialização, conversões e sobrecarga. (N4140, [§3.9.1](https://timsong-cpp.github.io/cppwp/n4140/basic.fundamental); Meyers, itens 7 e 8, p. 49–51 e 58–60.)

| Família | Tipos e uso | Referência |
| --- | --- | --- |
| Booleano | `bool` tem os valores `false` e `true` e integra a família dos tipos integrais. | N4140, §3.9.1; Meyers, item 6, p. 43–44, para exemplo de uma variável booleana. |
| Inteiros com sinal | `signed char`, `short`, `int`, `long` e `long long`. Cada tipo oferece pelo menos tanto espaço de armazenamento quanto o anterior na lista. | N4140, §3.9.1; Meyers, item 7, p. 49–51, para exemplos com `int`. |
| Inteiros sem sinal | `unsigned char`, `unsigned short`, `unsigned int`, `unsigned long` e `unsigned long long`. Seus valores começam em zero e suas operações aritméticas têm resultado módulo 2 elevado ao número de bits de valor do tipo quando a operação é realizada nesse tipo após as promoções. | N4140, [§3.9.1](https://timsong-cpp.github.io/cppwp/n4140/basic.fundamental) e [§5](https://timsong-cpp.github.io/cppwp/n4140/expr). |
| Caracteres | `char`, `signed char` e `unsigned char` são três tipos distintos. A implementação determina se `char` simples tem a faixa de `signed char` ou a de `unsigned char`. A família também inclui `wchar_t`, `char16_t` e `char32_t`. | N4140, §3.9.1; Meyers, item 1, p. 15–16, para um array de `const char`. |
| Ponto flutuante | `float`, `double` e `long double`. A precisão de `double` é pelo menos a de `float`, e a de `long double` é pelo menos a de `double`. | N4140, §3.9.1; Meyers, item 7, p. 51, para conversão de `double` em `int`. |
| Ausência de valor | `void` é um tipo incompleto sem valores. Em uma declaração como `void registrar(int)`, indica que a função não devolve valor. | N4140, §3.9.1 e [§8.3.5](https://timsong-cpp.github.io/cppwp/n4140/dcl.fct); Meyers, item 8, p. 59, para exemplos de funções com esse retorno. |
| Literal nulo | `nullptr` tem tipo `std::nullptr_t`. Esse tipo é distinto dos tipos de ponteiro, embora o literal possa ser convertido a um valor de ponteiro nulo. Em uma sobrecarga com `int` e `void*`, `0` seleciona a versão inteira e `nullptr` seleciona a de ponteiro. | N4140, §3.9.1 e [§4.10](https://timsong-cpp.github.io/cppwp/n4140/conv.ptr); Meyers, item 8, p. 58–60. |

### Inicialização e perda de informação

Na inicialização com chaves, C++ diagnostica conversões classificadas como *narrowing*, como a conversão de ponto flutuante para inteiro. A inicialização com `=` admite essa conversão e descarta a parte fracionária quando o valor truncado é representável no tipo de destino. Para tipos fundamentais, a forma vazia `{}` inicializa o valor com zero ou o equivalente do tipo. (Meyers, item 7, p. 49–52; N4140, [§4.9](https://timsong-cpp.github.io/cppwp/n4140/conv.fpint) e [§8.5.4](https://timsong-cpp.github.io/cppwp/n4140/dcl.init.list).)

```cpp
int quantidade{12};
double medida{3.75};
int parte_inteira = medida;  // 3
// int invalido{medida};     // erro: conversão de double para int
bool ativo{};
```

## 8. Representação dos tipos

### Valor, armazenamento e alinhamento

A **representação do objeto** é a sequência de bytes de C++ que ocupa seu armazenamento. A **representação do valor** corresponde aos bits que determinam o valor. O armazenamento pode conter bits ou bytes de preenchimento (*padding*). Consequentemente, comparar bytes brutos pode produzir um resultado diferente de comparar os valores dos membros de uma estrutura. (N4140, [§3.9](https://timsong-cpp.github.io/cppwp/n4140/basic.types) e [§5.3.3](https://timsong-cpp.github.io/cppwp/n4140/expr.sizeof).)

| Recurso | O que indica | Referência |
| --- | --- | --- |
| `sizeof(T)` | Tamanho de um objeto de tipo `T` em bytes de C++. Para classes, inclui o preenchimento necessário para dispor objetos em um array. | N4140, §5.3.3. |
| `sizeof(char)` e `CHAR_BIT` | O tamanho de `char` é 1 por definição. A macro `CHAR_BIT`, de `<climits>`, informa quantos bits há em um byte na implementação. | N4140, [§1.7](https://timsong-cpp.github.io/cppwp/n4140/intro.memory) e §5.3.3. |
| `alignof(T)` | Requisito de alinhamento em bytes para o tipo completo, que restringe os endereços onde seus objetos podem começar. | N4140, [§3.11](https://timsong-cpp.github.io/cppwp/n4140/basic.align) e [§5.3.6](https://timsong-cpp.github.io/cppwp/n4140/expr.alignof). |
| `alignas(...)` | Permite solicitar um alinhamento suportado em uma declaração. O pedido deve respeitar o alinhamento exigido pelo tipo. | N4140, [§7.6.2](https://timsong-cpp.github.io/cppwp/n4140/dcl.align). |

### Largura dos inteiros e representação das enumerações

O tamanho exato de tipos como `int` e `long` depende da implementação. Quando existe na plataforma, `std::uint32_t`, de `<cstdint>`, identifica um inteiro sem sinal de largura exata de 32 bits. Meyers usa esse tipo como base de uma enumeração e na declaração de campos de bits. Em um `enum class`, o tipo subjacente padrão é `int`. Uma declaração como `enum class Estado : std::uint32_t` fixa explicitamente a base. Para um `enum` sem escopo e sem tipo subjacente declarado, a implementação escolhe um tipo integral capaz de representar seus enumeradores segundo as regras da linguagem. (Meyers, item 10, p. 69–71, e item 30, p. 213; N4140, §3.9.1, [§7.2](https://timsong-cpp.github.io/cppwp/n4140/dcl.enum) e [§18.4.1](https://timsong-cpp.github.io/cppwp/n4140/cstdint.syn).)

### Campos de bits e representação compacta

Um campo de bits declara a largura de um membro em bits, como em `unsigned int modo : 3;`. A alocação e a ordem dos campos dependem da implementação. O operador `&` não pode tomar o endereço de um campo de bits. Se um campo é passado a um parâmetro por referência constante, a referência liga-se a um temporário que contém uma cópia do valor. Isso explica por que encaminhar o campo diretamente com *perfect forwarding* falha no exemplo de Meyers. (Meyers, item 30, p. 213–214; N4140, [§9.6](https://timsong-cpp.github.io/cppwp/n4140/class.bit).)

A especialização `std::vector<bool>` ilustra outra forma de armazenamento compacto. Seu `operator[]` para um vetor mutável devolve um objeto intermediário (*proxy*) conversível a `bool`. Uma declaração como `bool flag = bits[0];` materializa o valor, enquanto `auto flag = bits[0];` pode conservar o proxy e sua dependência do vetor. Se o vetor era temporário, usar esse proxy posteriormente pode acessar armazenamento já destruído. (Meyers, item 6, p. 43–47.)

## 9. Tipos compostos

C++ classifica como **tipos compostos** arrays, funções, ponteiros, referências, classes, uniões, enumerações e ponteiros para membros não estáticos. É possível combinar essas construções, por exemplo em um array de ponteiros. A classificação reúne tanto formas de organizar dados quanto tipos que designam outros objetos ou funções. (N4140, [§3.9.2](https://timsong-cpp.github.io/cppwp/n4140/basic.compound).)

| Categoria | Exemplo | Comportamento e referência |
| --- | --- | --- |
| Array nativo | `int notas[3]{7, 8, 9};` | Representa três elementos contíguos de mesmo tipo. O tamanho faz parte do tipo de um array de tamanho conhecido. Em muitos contextos a expressão se converte em ponteiro para o primeiro elemento. Um parâmetro declarado `int a[3]` é ajustado a `int*`; uma referência como `int (&a)[3]` preserva o tamanho no tipo. (Meyers, item 1, p. 15–17; N4140, [§8.3.4](https://timsong-cpp.github.io/cppwp/n4140/dcl.array).) |
| Função | `int dobrar(int);` | O tipo da função inclui o retorno e os tipos dos parâmetros. Uma função pode ser designada por ponteiro ou referência. (Meyers, item 1, p. 17–18; N4140, §8.3.5.) |
| Ponteiro | `int* p = &notas[0];` | Pode indicar um objeto ou, conforme o tipo, uma função. Pode conter um valor nulo, como em `int* p = nullptr;`. (Meyers, item 1, p. 12–13, e item 8, p. 58–60; N4140, §3.9.2.) |
| Referência | `int& primeira = notas[0];` | Vincula-se a uma entidade existente. C++11 distingue referências lvalue (`T&`) e rvalue (`T&&`). Em certos contextos de dedução, `T&&` pode atuar como uma referência de encaminhamento, chamada *universal reference* por Meyers. (Meyers, item 1, p. 10–14, e item 24, p. 164–167; N4140, [§8.3.2](https://timsong-cpp.github.io/cppwp/n4140/dcl.ref).) |
| Classe ou estrutura | `struct Ponto { double x; double y; };` | Pode reunir dados de tipos diferentes e declarar operações. Tanto `class` quanto `struct` definem tipos de classe. O acesso padrão aos membros é privado em `class` e público em `struct`. (Meyers, item 15, p. 100–101, para a classe com coordenadas; N4140, [§9](https://timsong-cpp.github.io/cppwp/n4140/class) e [§11](https://timsong-cpp.github.io/cppwp/n4140/class.access).) |
| União | `union Dado { int inteiro; double real; };` | Seus membros compartilham armazenamento. Em geral, no máximo um membro de dados não estático está ativo a cada instante. (N4140, [§9.5](https://timsong-cpp.github.io/cppwp/n4140/class.union).) |
| Enumeração | `enum class Semaforo { vermelho, amarelo, verde };` | Define um tipo próprio com constantes nomeadas. A forma com escopo permite `Semaforo::verde` e impede conversão implícita para inteiro. Um `enum` tradicional introduz os enumeradores no escopo envolvente e admite promoção integral conforme suas regras. (Meyers, item 10, p. 67–71; N4140, §7.2.) |
| Ponteiro para membro | `double Ponto::* coord = &Ponto::x;` | Designa um membro não estático de uma classe. Com um objeto `Ponto p`, a expressão `p.*coord` acessa o membro indicado. (N4140, [§8.3.3](https://timsong-cpp.github.io/cppwp/n4140/dcl.mptr) e [§5.5](https://timsong-cpp.github.io/cppwp/n4140/expr.mptr.oper).) |

### Tipos da biblioteca padrão

| Tipo | Uso | Referência |
| --- | --- | --- |
| `std::array<T, N>` | Contêiner de tamanho fixo. O número de elementos faz parte do tipo e os elementos são armazenados no próprio objeto do contêiner. | Meyers, item 1, p. 16–17, e item 29, p. 204–205. |
| `std::vector<T>` | Contêiner de tamanho variável. Em `std::vector<int> a(10, 20);`, o construtor cria dez elementos com valor 20. Em `std::vector<int> b{10, 20};`, a lista contém dois elementos, 10 e 20. | Meyers, item 7, p. 56; N4140, [§23.3.6](https://timsong-cpp.github.io/cppwp/n4140/vector). |
| `std::tuple<Ts...>` | Agrupa elementos que podem ter tipos diferentes. O livro reúne nome, e-mail e reputação em uma tupla e usa `std::get<I>` para acesso por posição. | Meyers, item 10, p. 71–73. |

## Referências bibliográficas

- MEYERS, Scott. *Effective Modern C++: 42 specific ways to improve your use of C++11 and C++14*. 1. ed. Sebastopol: O’Reilly Media, 2015. ISBN 978-1-491-90399-5. A ficha do exemplar registra a primeira edição em novembro de 2014 e o copyright em 2015.
- ISO/IEC JTC 1/SC 22/WG 21. *Working Draft, Standard for Programming Language C++*. Documento N4140, 2014. [Índice da versão consultável por seção](https://timsong-cpp.github.io/cppwp/n4140/).

## Uso de I.A.

O ChatGpt foi utilizado para revisão ortográfica, de coesão e corência, e como agente de formatação do texto. Não foi utilizado como fonte de consulta para informações do texto