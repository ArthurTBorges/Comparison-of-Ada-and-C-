## Modularização

* **Como Ada 2012 trata o conceito:** A unidade fundamental de modularização é o pacote (`package`), dividido em duas partes verificadas pelo compilador: a especificação (`package ... is`), que define a interface pública e uma seção `private`, e o corpo (`package body ... is`), que contém a implementação. A importação ocorre pela cláusula `with` e `use`. Além disso, Ada 2012 suporta pacotes filhos hierárquicos (ex.: `Sensores.Calibracao`), permitindo estender uma hierarquia sem recompilar o pacote pai.
* **Como C++17 trata o conceito:** C++17 separa a organização lógica da organização física. Para evitar colisões de nomes, utiliza `namespace`. Contudo, para dividir o código em unidades reutilizáveis, a linguagem depende do pré-processador textual `#include`, separando arquivos de cabeçalho e arquivos de implementação além de namespaces anônimos ou `static` para restringir a visibilidade interna à unidade de tradução.
* **Principais diferenças:** Enquanto Ada 2012 trata módulos como entidades de primeira classe checadas pelo compilador, C++17 realiza apenas a cópia e cola dos cabeçalhos pelo pré-processador antes que o compilador verifique a sintaxe e os tipos.
* **Decisão de Projeto:** Ada prioriza confiabilidade, segurança e engenharia de sistemas críticos, eliminando ambiguidades de interface e dependências ocultas. Já o C++17 preserva a retrocompatibilidade total com C e seu modelo histórico de pré-processamento textual.
* **Vantagens:**
  * **Ada 2012:** Forte encapsulamento; ausência de inclusão múltipla duplicada; mensagens de erro claras e determinísticas; verificação rigorosa de dependências.
  * **C++17:** Flexibilidade estrutural; facilidade para geração condicional de código via macros; facilidade de aprendizado para quem utilizava C.
* **Desvantagens:**
  * **Ada 2012:** Maior rigidez estrutural e verbosidade na separação obrigatória entre arquivos `.ads` e `.adb`; menor flexibilidade.
  * **C++17:** Fragilidade à ordem dos `#include`, necessidade de include guards (`#ifndef` ou `#pragma once`); aumento significativo no tempo de compilação em projetos de grande porte.
* **Impacto nas Propriedades:** Ada 2012 favorece confiabilidade, legibilidade e modificabilidade em sistemas críticos de grande porte. C++17 favorece compatibilidade legada e redigibilidade inicial, mas penaliza a confiabilidade estrutural e o tempo de build.
* **Trade-off:** Ada 2012 transfere ao compilador a responsabilidade de gerenciar interfaces e visibilidade, sacrificando parte da flexibilidade sintática em troca de segurança e previsibilidade. Já o C++17 transfere ao programador a responsabilidade de gerenciar cabeçalhos, include guards e isolamento de macros, preservando a compatibilidade com C ao custo de maior fragilidade estrutural.
* **Evolução posterior:** No C++20, a introdução dos módulos (`export module` / `import`) superou a dependência estrutural exclusiva do pré-processador textual `#include`, resolvendo o vazamento de macros e a análise repetida de cabeçalhos presentes até o C++17.

### Referências
* ISO/IEC 8652:2012(E). *Ada Reference Manual: Language and Standard Libraries* (incluindo Annex D - Real-Time Systems e Annex H High Integrity Systems, Seção H.4). Geneva: ISO, 2012.
* ISO/IEC 14882:2017. *Programming Languages - C++*. Geneva: ISO, 2017.
* SEBESTA, Robert W. *Concepts of Programming Languages*. 11. ed. Pearson, 2016.