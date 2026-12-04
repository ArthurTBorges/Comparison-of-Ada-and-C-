# Experimentos — Tópicos 24 a 29 (Ada 2012 vs. C++17)

Este documento registra os comandos de compilação, experimentos e resultados observados para os tópicos **24 (Modularização)**, **25 (Compilação separada)**, **26 (Polimorfismo)**, **27 (Programação genérica)**, **28 (Sobrecarga)** e **29 (Tratamento de exceções)**.

## Ambiente de referência

* **Ada 2012:** `gnatmake -gnat2012` (via container Docker definido no [Dockerfile](../../Dockerfile)).
* **C++17:** `g++ 15.2.0` com `-std=c++17 -Wall -Wextra` (executado e validado sem warnings).

---

## Tópico 24 — Modularização

* **Arquivos:**
  * Ada: `ADA/modularizacao/sensores.ads`, `sensores.adb`, `sensores-calibracao.ads`, `sensores-calibracao.adb`, `main_mod.adb`
  * C++: `C++/modularizacao/sensores.hpp`, `sensores.cpp`, `main_mod.cpp`
* **O que o experimento demonstra:**
  * Separação explícita entre especificação (`.ads`, com seção `private`) e corpo (`.adb`) em Ada, além de **pacotes filhos hierárquicos** (`Sensores.Calibracao`) estendendo o pacote pai sem recompilá-lo.
  * Separação convencional em `.hpp`/`.cpp` em C++17 usando *include guards* (`#ifndef`), `namespace` aninhado (`namespace sensores::calibracao` do C++17) e `namespace {}` anônimo para visibilidade interna à unidade de tradução.
* **Comandos:**
  * Ada: `gnatmake -gnat2012 main_mod.adb && ./main_mod`
  * C++: `g++ -std=c++17 -Wall -Wextra main_mod.cpp sensores.cpp -o main_mod && ./main_mod`
* **Saída observada (C++):**
  ```text
  Kelvin: 297.65
  ```

---

## Tópico 25 — Compilação separada

* **Arquivos:**
  * Ada: `ADA/compilacao_separada/operacoes.ads`, `operacoes.adb`, `operacoes-dobrar.adb`, `main_comp.adb`
  * C++: `C++/compilacao_separada/operacoes.hpp`, `operacoes.cpp`, `main_comp.cpp`
* **O que o experimento demonstra:**
  * Em Ada 2012, o corpo da função `Dobrar` é isolado via `is separate` em `operacoes-dobrar.adb` mantendo o escopo do pacote `Operacoes`, e o `gnatmake` / `gnatbind` verifica os metadados `.ali` para garantir consistência de versões entre unidades.
  * Em C++17, cada `.cpp` é compilado independentemente para um arquivo objeto (`.o`) e ligado pelo *linker* sem validação cruzada da *One Definition Rule* (ODR) caso `operacoes.hpp` seja alterado sem recompilar todas as unidades dependentes.
* **Comandos (build completo e build em etapas):**
  * Ada (completo): `gnatmake -gnat2012 main_comp.adb && ./main_comp`
  * Ada (etapas):
    ```bash
    gcc -c -gnat2012 operacoes.adb
    gcc -c -gnat2012 operacoes-dobrar.adb
    gcc -c -gnat2012 main_comp.adb
    gnatbind main_comp.ali
    gnatlink main_comp.ali -o main_comp
    ```
  * C++ (completo): `g++ -std=c++17 -Wall -Wextra main_comp.cpp operacoes.cpp -o main_comp && ./main_comp`
  * C++ (etapas):
    ```bash
    g++ -std=c++17 -Wall -Wextra -c operacoes.cpp -o operacoes.o
    g++ -std=c++17 -Wall -Wextra -c main_comp.cpp -o main_comp.o
    g++ main_comp.o operacoes.o -o main_comp
    ```
* **Saída observada (C++):**
  ```text
  Dobro de 21: 42
  ```

---

## Tópico 26 — Polimorfismo

* **Arquivos:** `ADA/polimorfismo/main_poli.adb` e `C++/polimorfismo/main_poli.cpp`
* **O que o experimento demonstra:**
  1. **Ad-hoc:** sobrecarga de `Formatar` / `formatar`.
  2. **Inclusão (dinâmico):** `tagged`, `interface` (`Registravel`), `overriding` e parâmetros amplos de classe (`Sensor'Class`, `Registravel'Class`) em Ada com dois subtipos (`Termometro` e `Termometro_mercurio`) vs. `virtual`, `override`, `final`, destrutor virtual e `std::unique_ptr<Sensor>` com *vtable* em C++17.
  3. **Baseado em valores (fechado, na stack):** registro variante em Ada vs. `std::variant` + `std::visit` em C++17.
  4. **Paramétrico (estático):** `generic` instanciado com `new` em Ada vs. `template` + `if constexpr` em C++17.
* **Comandos:**
  * Ada: `gnatmake -gnat2012 main_poli.adb && ./main_poli`
  * C++: `g++ -std=c++17 -Wall -Wextra main_poli.cpp -o main_poli && ./main_poli`
* **Saída observada (C++):**
  ```text
  [Inclusao/vtable] Termometro -> Double: 25.400000
  [Inclusao/vtable] Termometro_mercurio -> Double: 1013.200000
  [Estatico/template] Termometro -> Double: 25.400000
  [Valor] Double: 22.000000
  [Valor] Int: 1012
  ```

---

## Tópico 27 — Programação genérica

* **Arquivos:** `ADA/programacao_generica/main_pgen.adb` e `C++/programacao_generica/main_pgen.cpp`
* **O que o experimento demonstra:**
  * Contrato explícito (`type Elemento is private`, objeto formal `Zero`, subprograma formal `with function "+" ... is <>`) validado antecipadamente pelo compilador e instanciado explicitamente com `new` em Ada.
  * *Templates* baseados em *duck typing*/*two-phase lookup*, `static_assert(std::is_arithmetic_v<T>)`, dedução de argumentos de classe (CTAD) e *fold expression* variádica (`(args + ...)`) com `if constexpr` em C++17.
* **Comandos:**
  * Ada: `gnatmake -gnat2012 main_pgen.adb && ./main_pgen`
  * C++: `g++ -std=c++17 -Wall -Wextra main_pgen.cpp -o main_pgen && ./main_pgen`
* **Saída observada (C++):**
  ```text
  Total Int: 35
  Total Double: 12.5
  Soma Variadica: 10.5
  ```

---

## Tópico 28 — Sobrecarga

* **Arquivos:** `ADA/sobrecarga/main_sob.adb` e `C++/sobrecarga/main_sob.cpp`
* **O que o experimento demonstra:**
  * Sobrecarga de métodos/primitivas (`Mover`/`mover`), operadores (`"+"`/`operator+`) e subprogramas livres (`Exibir`/`exibir`).
  * Diferenças fundamentais: Ada resolve sobrecargas pelo **tipo de retorno esperado** (`Valor_Padrao`) e **não faz coerções implícitas** (`Exibir (Float (42))`), enquanto C++ ignora o tipo de retorno, diferencia métodos por `const` (`descrever()` vs. `descrever() const`) e aplica promoções implícitas (`exibir('A')` promove `char` → `int`, `exibir(3.5f)` promove `float` → `double`).
* **Comandos:**
  * Ada: `gnatmake -gnat2012 main_sob.adb && ./main_sob`
  * C++: `g++ -std=c++17 -Wall -Wextra main_sob.cpp -o main_sob && ./main_sob`
* **Saída observada (C++):**
  ```text
  Ponto mutavel: (6, 2)
  Ponto const: (3, 4)
  Int: 42
  Int: 65
  Double: 3.5
  Ponto: (9, 6)
  ```

---

## Tópico 29 — Tratamento de exceções

* **Arquivos:**
  * Ada: `ADA/tratamento_excecao/recursos.ads`, `recursos.adb`, `main_trat.adb`
  * C++: `C++/tratamento_excecao/main_trat.cpp`
* **O que o experimento demonstra:**
  * Sinalização e captura nativas (`exception` / `raise ... with` / `Exception_Message` vs. `throw std::invalid_argument` / `try-catch`).
  * Repropagação (`raise;` vs. `throw;`) combinada com limpeza determinística ao sair do frame (`Ada.Finalization.Controlled` em Ada vs. destrutor RAII durante o *stack unwinding* em C++).
  * Alternativa sem exceções baseada em valores na *stack*: registro variante (`Resultado_Div`) em Ada vs. `noexcept` + `std::variant<double, Erro>` em C++17.
* **Comandos:**
  * Ada: `gnatmake -gnat2012 main_trat.adb && ./main_trat`
  * C++: `g++ -std=c++17 -Wall -Wextra main_trat.cpp -o main_trat && ./main_trat`
* **Saída observada (C++):**
  ```text
  [C++ RAII] Recurso adquirido, id: 1
  [C++] Log intermediario; repropagando excecao...
  [C++ RAII] Recurso liberado deterministicamente, id: 1
  Erro capturado: Divisor nao pode ser zero
  Falha controlada sem excecao
  ```
