## Sobrecarga

* **Como Ada 2012 trata o conceito:** Ada 2012 suporta a sobrecarga de subprogramas, operações primitivas de tipos etiquetados, literais enumerados e operadores predefinidos, utilizando tanto os tipos dos parâmetros quanto o tipo de retorno esperado pelo contexto para resolver chamadas. A linguagem não realiza coerções implícitas entre tipos e proíbe a sobrecarga do operador de atribuição e das formas de curto-circuito. Embora o operador `:=` seja fixo, Ada permite customizar a inicialização, cópia e destruição por meio de tipos controlados, sobrescrevendo os procedimentos.
* **Como C++17 trata o conceito:** C++17 permite sobrecarregar funções e a maioria dos operadores da linguagem via `operator@`, resolvendo a chamada estaticamente apenas pelos tipos dos argumentos por meio de uma hierarquia de conversões implícitas. Embora C++17 permita sobrecarregar os operadores lógicos `&&` e `||`, versões sobrecarregadas passam a se comportar como chamadas de função comuns, avaliando ambos os operandos, contrário à escolha de Ada de proibir a sobrecarga de `and then` e `or else`.
* **Decisão de Projeto:** Ada prioriza confiabilidade, segurança de tipos e legibilidade em sistemas críticos, evitando resoluções acidentais causadas por promoções automáticas ou perda de semântica de curto-circuito. C++17 prioriza expressividade e redigibilidade para que tipos definidos pelo usuário (como ponteiros inteligentes, iteradores e objetos funcionais) imitem o comportamento de tipos primitivos.
* **Vantagens:**
  * **Ada 2012:** Resolução livre de conversões implícitas ocultas; preservação garantida do curto-circuito em `and then`/`or else`, possibilidade de sobrecarregar funções apenas pelo tipo de retorno; customização explícita e auditável de cópia via tipos controlados.
  * **C++17:** Integração uniforme de tipos definidos pelo usuário com operadores nativos, literais customizados e de movimentação (move assignment `operator=`).
* **Desvantagens:**
  * **Ada 2012:** Menor flexibilidade sintática e necessidade de qualificação explícita de tipo quando o contexto de retorno é ambíguo.
  * **C++17:** Interação complexa entre regras de sobrecarga, conversões implícitas e referências de encaminhamento, podendo gerar resoluções inesperadas, custos ocultos de cópia ou perda acidental de curto-circuito ao sobrecarregar `&&` e `||`.
* **Impacto nas Propriedades:** Ada 2012 favorece fortemente a confiabilidade e a legibilidade; C++17 favorece a redigibilidade e a ergonomia de bibliotecas, mas pode comprometer a legibilidade e a previsibilidade em hierarquias complexas de sobrecarga.
* **Trade-off:** Ada 2012 restringe a liberdade sintática e exige explicitação de tipos em contextos ambíguos para eliminar conversões implícitas e garantir comportamento determinístico, enquanto C++17 entrega maior expressividade na sobrecarga de operadores ao custo de regras de resolução complexas e possíveis custos ocultos em tempo de execução.

### Referências do Tópico
* ISO/IEC 8652:2012(E). *Ada Reference Manual: Language and Standard Libraries* (incluindo Annex D - Real-Time Systems e Annex H High Integrity Systems, Seção H.4). Geneva: ISO, 2012.
* ISO/IEC 14882:2017. *Programming Languages - C++*. Geneva: ISO, 2017.
* MEYERS, Scott. *Effective Modern C++: 42 Specific Ways to Improve Your Use of C++11 and C++14*. O'Reilly Media, 2015.
* SEBESTA, Robert W. *Concepts of Programming Languages*. 11. ed. Pearson, 2016.