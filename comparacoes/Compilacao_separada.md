## Compilação separada

* **Como Ada 2012 trata o conceito:** Ada 2012 adota a compilação separada com verificação rigorosa de interfaces: cada pacote tem sua especificação (`.ads`) e corpo (`.adb`) compilados com geração de metadados de interface, e a etapa que verifica se todos os módulos dependentes foram compilados contra a mesma versão da especificação. Além da cláusula `separate` permite isolar corpos de subprogramas em arquivos distintos mantendo o escopo léxico original.
* **Como C++17 trata o conceito:** C++17 utiliza compilação independente de unidades de tradução: cada arquivo `.cpp` é pré-processado e compilado isoladamente em um arquivo objeto (`.o`), cabendo ao linker resolver os símbolos pelo nome decorado. Como o name mangling codifica o escopo e os tipos dos parâmetros das funções, assinaturas de funções incompatíveis são detectadas pelo linker; porém, o linker tradicional não valida se as definições internas de classes, structs ou templates nos cabeçalhos permanecem idênticas entre diferentes unidades de tradução que resulta em comportamento indefinido sem diagnóstico obrigatório pelo padrão.
* **Decisão de Projeto:** Ada prioriza confiabilidade e integridade de sistemas críticos ao exigir consistência verificável entre módulos. C++17 preserva a compatibilidade com o modelo de linker de C e aumenta o paralelismo na compilação independente de arquivos `.cpp`.
* **Vantagens:**
  * **Ada 2012:** Garantia estática de consistência entre especificações e clientes, prevenção de inconsistências de layout de tipos entre módulos.
  * **C++17:** Compilação paralela por unidade de tradução; integração direta com toolchains e bibliotecas objeto em C.
* **Desvantagens:**
  * **Ada 2012:** Exige ordem hierárquica rígida na compilação das especificações e maior acoplamento aos metadados gerados pelo compilador.
  * **C++17:** Recompilações em cascata quando cabeçalhos incluídos são modificados; risco de violações silenciosas na definição de tipos caso um cabeçalho seja alterado sem recompilar todos os dependentes.
* **Impacto nas Propriedades:** Ada 2012 privilegia confiabilidade e manutenibilidade segura em sistemas de grande escala; C++17 privilegia velocidade de compilação incremental/paralela e interoperabilidade binária, penalizando a segurança contra inconsistências de cabeçalho.
* **Trade-off:** Ada 2012 transfere ao compilador e ao binder a checagem de consistência entre unidades de compilação ao custo de impor uma ordem de dependências estrita. C++17 oferece independência total entre unidades de tradução ao custo de passar ao sistema de build e ao programador a manutenção da coerência da ODR.
* **Evolução posterior:** Com os módulos do C++20, interfaces pré-compiladas passam a preservar limites entre unidades de tradução, aproximando o modelo de compilação do C++ da verificação de interfaces já presente no Ada.

### Referências do Tópico
* ISO/IEC 8652:2012(E). *Ada Reference Manual: Language and Standard Libraries* (incluindo Annex D - Real-Time Systems e Annex H High Integrity Systems, Seção H.4). Geneva: ISO, 2012.
* ISO/IEC 14882:2017. *Programming Languages - C++*. Geneva: ISO, 2017.
* SEBESTA, Robert W. *Concepts of Programming Languages*. 11. ed. Pearson, 2016.
