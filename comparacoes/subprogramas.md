# Subprogramas: Ada × C++

**Status:** C++ executado. Ada ainda não compilado (`subprogramas.adb`).

| Aspecto | Ada | C++ |
|---|---|---|
| Tipos de subprograma | `procedure` (não retorna valor) e `function` [RM 6.1] | Funções e métodos |
| Parâmetros reais | Associação **posicional ou nomeada**; posicionais vêm antes das nomeadas [RM 6.4] | Somente posicional |
| Valores *default* | Parâmetro omitido precisa de expressão *default* [RM 6.4] | Argumentos *default* |
| Modo de passagem | `in`, `out`, `in out` declaram a **direção** [RM 6.2] | Valor, referência, referência `const`, ponteiro: declaram o **mecanismo** |
| Mecanismo real | Elementares por cópia; `tagged`, `limited` e tarefas por referência; demais, não especificado [RM 6.2] | Definido pelo tipo do parâmetro |
| Funções como valor | Ponteiros para subprograma (`access function`) | Lambdas com captura e ponteiros para função [Meyers, Itens 31-34] |
| Forma curta | *Expression function* [RM 6.8] | Lambda ou função `constexpr` |
| Retorno sem `return` | `Program_Error` em execução [RM 6.4] | Comportamento indefinido (verificar na ISO C++) |

## Decisão de projeto e consequências
- **Ada:** descrever a intenção (`in`/`out`/`in out`) e deixar o compilador escolher cópia ou referência. *Vantagem:* leitura clara e liberdade de otimização; chamadas nomeadas documentam o código. *Desvantagem:* para tipos não especificados, acessar o mesmo objeto por dois caminhos é um erro limitado (*bounded error*) que pode levantar `Program_Error` [RM 6.2].
- **C++:** o programador escolhe o mecanismo, e a biblioteca moderna o ajuda (por exemplo, passar por valor e mover, quando o parâmetro sempre é copiado e é barato de mover [Meyers, Item 41]). *Desvantagem:* captura por referência em lambdas pode gerar referência pendente [Meyers, Item 31].
- **Trade-off:** intenção declarativa e segurança (Ada) contra controle explícito e desempenho (C++).

## Fontes
Ada RM 6.1, 6.2, 6.4, 6.8. Meyers, Itens 31 a 34 e 41. **A verificar:** retorno sem `return` e argumentos *default* na ISO C++.
