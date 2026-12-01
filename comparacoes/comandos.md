# Comandos: Ada × C++

**Status:** C++ executado. Ada ainda não compilado (`comandos.adb`).

| Categoria | Ada | C++ |
|---|---|---|
| Seleção | `if`; `case` precisa cobrir todos os valores [RM 5.4] | `if`; `switch` não exige cobertura e continua no próximo `case` sem `break` |
| Repetição | `loop`, `while`, `for` sobre faixa ou iterador [RM 5.5] | `for`, `while`, `do-while`, `for` por intervalo [Meyers, Item 5] |
| Desvio | `exit`, `goto`, `return` [RM 5.7, 5.8, 6.5] | `break`, `continue`, `goto`, `return` |
| Blocos | `declare ... begin ... end` [RM 5.6] | Bloco `{}` |
| Erros | `raise` e tratadores [RM 11] | `throw`, `try`, `catch` |

## Decisão de projeto e consequências
- **Ada:** o `case` exaustivo e os blocos explícitos (`end if`, `end loop`) são decisões de legibilidade e confiabilidade. *Vantagem:* esquecer um valor é erro de compilação. *Desvantagem:* verbosidade.
- **C++:** comandos curtos herdados de C e novas formas (`for` por intervalo, `constexpr` com laços a partir do C++14). *Vantagem:* concisão e eficiência. *Desvantagem:* `switch` permite *fallthrough* silencioso (o experimento usa `[[fallthrough]]` para explicitar). Em C++11, `constexpr` aceitava um único `return`; o C++14 removeu a restrição [Meyers, Item 15].
- **Trade-off:** segurança por exigência do compilador (Ada) contra concisão e liberdade (C++).

## Fontes
Ada RM 5.1 a 5.8, 6.5. Meyers, Itens 5 e 15; Item 25 para `return`.
**A verificar:** regras do `switch` e do *fallthrough* na ISO C++.
