## Programação genérica

* **Como Ada 2012 trata o conceito:** Ada 2012 implementa a programação genérica por meio de unidades genéricas, parametrizando pacotes ou subprogramas com tipos formais, objetos e subprogramas formais. O compilador valida o corpo genérico antecipadamente contra o contrato dos parâmetros formais, antes mesmo de qualquer instância e exige uma instância explícita com a palavra-chave `new`. Além disso, o uso de pacotes formais permite abstrações genéricas complexas com dependências totalmente explícitas.
* **Como C++17 trata o conceito:** C++17 utiliza templates baseados em instanciação implícita e duck typing em tempo de compilação, verificando as operações suportadas pelo tipo apenas no momento da instanciação e recorrendo a `static_assert`, `type_traits` ou SFINAE para impor restrições, complementados pela dedução de argumentos de classe (CTAD), `if constexpr` e fold expressions.
* **Principais diferenças:** Ada 2012 verifica a correção do código genérico de forma modular e antecipada contra uma interface formal explícita, enquanto C++17 adia a verificação completa das operações exigidas dos tipos para o momento em que o template é instanciado com argumentos concretos.
* **Decisão de Projeto:** Ada prioriza confiabilidade, legibilidade e detecção precoce de erros em sistemas críticos, transferindo ao compilador a verificação rigorosa dos contratos genéricos. C++17 prioriza abstrações de custo zero e máxima expressividade em tempo de compilação.
* **Vantagens:**
  * **Ada 2012:** Garantia de que qualquer instância que respeite o contrato formal compilará sem erros internos ocultos; diagnósticos de erro precisos e localizados no ponto da instanciação.
  * **C++17:** Escrita concisa sem necessidade de instância manual; especialização parcial/total de templates e geração de código otimizado igual ao escrito manualmente.
* **Desvantagens:**
  * **Ada 2012:** Maior verbosidade na declaração de parâmetros formais e instâncias explícitas, implementações como o compilador GNAT realizam expansão de código a cada instância, podendo ocorrer em duplicação de código objeto assim como em C++.
  * **C++17:** Diagnósticos de erro extensos e críticos quando restrições implícitas falham na instanciação; aumento no tempo de compilação causada pela expansão de definições nos arquivos de cabeçalho.
* **Impacto nas Propriedades:** Ada 2012 favorece confiabilidade, legibilidade e manutenibilidade em bibliotecas genéricas; C++17 favorece redigibilidade e desempenho em tempo de execução, penalizando o tempo de compilação e a clareza dos diagnósticos de erro.
* **Trade-off:** Ada 2012 diminui a concisão e liberdade de metaprogramação para melhorar contratos genéricos verificados antecipadamente, enquanto C++17 abre mão da checagem contratual antecipada para melhorar templates flexíveis e especializados, mesmo que ambas as linguagens possam sofrer com code bloat dependendo da estratégia de geração de código do compilador.
* **Evolução posterior:** No C++20, a introdução de Concepts resolveu grande parte das limitações do duck typing e da verbosidade do SFINAE no C++17, permitindo declarar restrições explícitas sobre parâmetros de templates com diagnósticos de erro muito mais claros, embora a verificação interna do corpo do template ainda dependa da instanciação, diferente do modelo do Ada.

### Referências do Tópico
* ISO/IEC 8652:2012(E). *Ada Reference Manual: Language and Standard Libraries* (incluindo Annex D - Real-Time Systems e Annex H High Integrity Systems, Seção H.4). Geneva: ISO, 2012.
* ISO/IEC 14882:2017. *Programming Languages - C++*. Geneva: ISO, 2017.
* MEYERS, Scott. *Effective Modern C++: 42 Specific Ways to Improve Your Use of C++11 and C++14*. O'Reilly Media, 2015.
* SEBESTA, Robert W. *Concepts of Programming Languages*. 11. ed. Pearson, 2016.
