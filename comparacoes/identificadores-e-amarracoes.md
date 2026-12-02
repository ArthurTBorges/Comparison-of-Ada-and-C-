# Identificadores e amarrações: Ada 95 e C++20

Uma amarração é uma associação criada dentro de um programa. Um nome pode ser associado a uma variável, um tipo ou uma função. Uma variável também é associada a um tipo, e uma chamada é associada à função que deve ser executada. Algumas dessas associações são decididas durante a compilação, enquanto outras podem depender do tipo do objeto durante a execução.

## Ada 95

Em Ada 95, um identificador começa por uma letra e pode continuar com letras, dígitos e sublinhados nas posições permitidas pela gramática. Palavras reservadas da linguagem não podem ser utilizadas como identificadores. Todos os caracteres são significativos, inclusive os sublinhados.

Ada não diferencia letras maiúsculas e minúsculas nos identificadores. Assim, `Total_Soma`, `total_soma` e `TOTAL_SOMA` representam o mesmo nome. O exemplo a seguir não pode declarar as duas variáveis na mesma região:

```ada
Total_Soma : Integer := 10;
-- total_soma : Integer := 20;
```

Uma declaração associa um nome a uma entidade ou a uma visão dessa entidade. Em muitos casos, a elaboração da declaração durante a execução também cria e inicializa o objeto. Uma declaração comum de objeto informa explicitamente seu subtipo:

```ada
Valor_Inicial : constant Integer := 5;
```

Ada 95 não possui um mecanismo geral equivalente ao `auto` de C++ para deduzir o tipo de uma declaração comum de objeto. A informação explícita pode facilitar a identificação do tipo, mas também torna algumas declarações mais longas.

Subprogramas podem ter uma especificação separada do corpo. A especificação informa o nome, os parâmetros e o retorno, enquanto o corpo fornece a implementação. A linguagem também permite sobrecarga de subprogramas e operadores. Nesse caso, o compilador utiliza o nome, os tipos, o contexto e o perfil das declarações visíveis para selecionar a operação correta.

A maior parte dessas amarrações é estática, pois pode ser determinada durante a compilação. Ada também permite amarração dinâmica em chamadas com tipos marcados. Quando uma operação primitiva recebe um valor class-wide, a implementação executada pode ser escolhida de acordo com o tipo do objeto durante a execução.

## C++20

C++20 também utiliza identificadores para nomear variáveis, funções, tipos, classes e namespaces. Um identificador não pode começar por um dígito nem ser uma palavra-chave. Algumas formas que usam sublinhados são reservadas para a implementação e devem ser evitadas pelo programador.

C++ diferencia letras maiúsculas e minúsculas. Dessa forma, as duas declarações seguintes criam variáveis diferentes:

```cpp
int Total_Soma = 10;
int total_soma = 20;
```

Uma declaração apresenta um nome e suas propriedades ao programa. Algumas declarações também são definições. Outras apenas informam que a entidade será definida em outro ponto. Uma função, por exemplo, pode ser declarada antes de seu corpo:

```cpp
int somar(int a, int b);

int somar(int a, int b) {
    return a + b;
}
```

C++20 pode declarar o tipo de uma variável explicitamente ou deduzi-lo a partir do inicializador:

```cpp
const auto valor_inicial = 5;
```

Nesse exemplo, o compilador deduz `int`. A variável continua tendo um tipo estático. `auto` reduz repetição, mas pode obrigar o leitor a analisar a expressão de inicialização para descobrir o tipo.

C++ permite sobrecarga de funções e operadores. A resolução considera as declarações encontradas, os tipos dos argumentos, as conversões disponíveis e as regras para templates. A linguagem também oferece despacho dinâmico por funções virtuais. Quando uma função virtual é chamada por meio de uma referência ou ponteiro para um objeto polimórfico, a implementação pode ser escolhida de acordo com o tipo real do objeto.

## Comparação

A regra de Ada para maiúsculas e minúsculas evita que uma diferença de capitalização crie outra entidade. Isso reduz erros de digitação, mas impede que a capitalização seja usada para distinguir nomes. C++ permite essa distinção, oferecendo mais possibilidades de nomenclatura, mas também permite nomes visualmente muito parecidos.

Ada 95 favorece declarações explícitas de tipos. C++20 permite dedução com `auto`. A escolha de Ada torna o tipo mais evidente no ponto da declaração. A escolha de C++ reduz repetição e facilita o uso de tipos longos, mas pode esconder informações do leitor.

As duas linguagens resolvem a maior parte das associações durante a compilação e permitem despacho durante a execução em situações de polimorfismo. A amarração estática favorece previsibilidade e otimização. A amarração dinâmica favorece extensibilidade, pois permite selecionar uma implementação de acordo com o objeto recebido.

## Exemplo do repositório

Os exemplos relacionados a este tema estão em `ADA/escopo/identificadores.adb` e `C++/escopo/identificadores.cpp`. Os dois arquivos foram compilados e executados no contêiner do projeto. Os comandos, versões e resultados observados estão registrados em `comparacoes/experimentos/resultados-escopo-identificadores.md`.

## Fontes

- Ada 95 Reference Manual. [Identifiers](https://www.adaic.org/resources/add_content/standards/95lrm/ARM_HTML/RM-2-3.html).
- Ada 95 Reference Manual. [Declarations](https://www.adaic.org/resources/add_content/standards/95lrm/ARM_HTML/RM-3-1.html).
- Ada 95 Reference Manual, seções 3.3.1, 6.1, 8.3 e 8.6.
- ISO C++ Committee. [C++20 working draft N4861](https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2020/n4861.pdf), seções sobre identificadores, declarações, dedução e sobrecarga.
