# Expressões × comandos: Ada × C++

**Status:** C++ executado (`expressoes_vs_comandos.cpp`). Ada ainda não compilado (`expressoes_vs_comandos.adb`).

| Construção | Produz valor em Ada? | Produz valor em C++? |
|---|---|---|
| Atribuição | Não: `:=` é comando [RM 5.2] | Sim: `(a = b = 4)` vale 4 (executado) |
| Condicional | `if` comando: não; `if` *expression* (Ada 2012): sim [RM 4.5.7] | `if`: não; `?:`: sim |
| Bloco | Não; usar *extended return* em funções [RM 6.5] | Não diretamente; a lambda invocada na hora (`[]{...}()`) produz valor (executado) |
| Seleção múltipla | `case` comando: não; `case` *expression*: sim | `switch`: não |
| Sinalização de erro | `raise` como comando e *raise expression* (Ada 2012) | `throw` é expressão (verificar na ISO C++) |

## Decisão de projeto e consequências
Ada separa comandos de expressões desde o início e só acrescentou formas condicionais em Ada 2012. *Vantagem:* o erro de digitar `=` no lugar de `==` não compila. *Desvantagem:* é preciso reescrever lógicas que em C++ caberiam numa expressão única. C++ permite `if (x = y)` (o g++ avisa com `-Wall`), o que dá concisão e abre espaço para erros. **Trade-off:** confiabilidade na leitura contra concisão.

## Fontes
Ada RM 4.5.7, 5.2, 6.5. **A verificar:** valor de atribuição e `throw` como expressão na ISO C++.
