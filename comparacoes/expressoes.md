# Expressões: Ada × C++

**Status:** C++ executado (g++ 13.3.0). Ada ainda não compilado (`expressoes.adb`).

| Categoria | Ada | C++ |
|---|---|---|
| Aritméticas e lógicas | Operadores definidos em RM 4.5; `and then`/`or else` fazem curto-circuito | Operadores de C; `&&` e `\|\|` fazem curto-circuito (verificar na ISO C++) |
| Condicionais | `if` e `case` *expressions* desde Ada 2012; precisam de parênteses [RM 4.5.7] | Operador ternário `?:` |
| Agregados / inicialização | Agregados posicionais e nomeados, com `others` | Inicialização com `{}`, que proíbe conversões de estreitamento [Meyers, Item 7] |
| Tipos e valores | Conversões e expressões qualificadas explícitas | Dedução de tipos com `auto` e `decltype`; `decltype((x))` produz `T&` [Meyers, Itens 2-3] |
| Avaliação em compilação | Expressões estáticas | `constexpr` [Meyers, Item 15] |
| Valores temporários | Sem categoria equivalente | *lvalue* e *rvalue*; `std::move` é só um *cast* para rvalue [Meyers, Item 23] |
| Funções como expressão | Funções de expressão (RM 6.8) e expressões quantificadas | Lambdas [Meyers, Cap. 6] |

## Decisão de projeto e consequências
- **Ada:** expressões e comandos são categorias separadas, e as formas condicionais só entraram em Ada 2012 para escrever contratos e evitar variáveis auxiliares. *Vantagem:* leitura clara e menos efeitos colaterais dentro de expressões. *Desvantagem:* mais verbosidade e recursos tardios. 
- **C++:** expressões ricas (categorias de valor, deduções, `constexpr`) para suportar semântica de movimentação e metaprogramação. *Vantagem:* eficiência e expressividade. *Desvantagem:* regras sutis (`decltype((x))`, ordem de avaliação, *proxies* com `auto`) que geram erros difíceis [Meyers, Itens 2, 3 e 6].
- **Trade-off:** simplicidade e previsibilidade (Ada) contra poder e custo cognitivo (C++).

## Experimentos
C++: `a = b = 0`, ternário, `decltype((x))` verificado por `static_assert`, array dimensionado por `constexpr`, lambda genérica. Ada: agregados, `if`/`case`/quantificadas, `and then`, `Constraint_Error` de índice (a executar).

## Fontes
Ada RM 4.3, 4.5, 4.5.7, 6.8. Meyers, Itens 2, 3, 6, 7, 15, 23 e Cap. 6.
**A verificar:** semântica de `&&`/`||` e ordem de avaliação em C++ na ISO C++ ou cppreference.
