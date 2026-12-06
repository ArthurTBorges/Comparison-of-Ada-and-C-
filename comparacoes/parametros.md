## Parâmetros

* **Como Ada 2012 trata o conceito:** Em Ada 2012, os parâmetros formais são declarados na assinatura do subprograma com tipo explícito e podem receber valores padrão (`:=`) em qualquer posição da lista. Na chamada, o programador pode associar os parâmetros reais por correspondência posicional, por correspondência nomeada utilizando o operador `=>` (permitindo reordenar argumentos livremente e omitir parâmetros padrão intermediários), ou de forma mista, desde que todos os argumentos posicionais precedam os nomeados.
* **Como C++17 trata o conceito:** Em C++17, a vinculação entre parâmetros formais e argumentos reais ocorre exclusivamente por correspondência posicional. Valores padrão são suportados na declaração da função, mas a linguagem exige que todos os parâmetros com valor default estejam agrupados contiguamente à direita na lista de parâmetros, impedindo a omissão seletiva de argumentos intermediários sem o uso de padrões de projeto auxiliares.
* **Principais diferenças:** Enquanto Ada 2012 suporta nativamente argumentos nomeados e permite valores padrão em qualquer posição da assinatura, C++17 restringe as chamadas à ordem posicional estrita e obriga que parâmetros opcionais fiquem no final da assinatura.
* **Decisão de Projeto:** Ada foi projetada para engenharia de sistemas críticos e de longa manutenção, priorizando a clareza no ponto de chamada para evitar a inversão acidental de argumentos do mesmo tipo. Já C++17 preserva a compatibilidade histórica com C e prioriza regras determinísticas de resolução de sobrecarga e estabilidade de ABI (Application Binary Interface), evitando a complexidade que parâmetros nomeados introduziriam na resolução de funções sobrecarregadas.
* **Vantagens:**
  * **Ada 2012:** Alta legibilidade nas chamadas de subprogramas, redução drástica de erros de troca de posição entre parâmetros de mesmo tipo e flexibilidade para omitir qualquer parâmetro opcional.
  * **C++17:** Modelo de chamada direto, previsível e sem ambiguidades na interação com sobrecarga de funções e templates.
* **Desvantagens:**
  * **Ada 2012:** Maior verbosidade na escrita das chamadas e acoplamento do código cliente aos nomes dos parâmetros formais definidos na especificação.
  * **C++17:** Chamadas com múltiplos argumentos booleanos ou numéricos tornam-se opacas (o conhecido problema de *boolean blindness*), exigindo o uso de *structs* de configuração ou do padrão *Builder* para recuperar legibilidade.
* **Impacto nas Propriedades:** Ada 2012 privilegia fortemente a legibilidade, a confiabilidade e a manutenibilidade do código cliente. C++17 favorece a concisão sintática e a eficiência na resolução estática de sobrecargas, mas delega ao programador o cuidado de evitar chamadas pouco legíveis.
* **Trade-off:** Ada 2012 sacrifica a concisão da chamada e introduz dependência sobre os nomes dos parâmetros formais em troca de autodocumentação e segurança contra trocas posicionais. Já C++17 mantém regras simples de vinculação posicional que facilitam a sobrecarga e o polimorfismo estático, ao custo de menor clareza em assinaturas extensas.

### Referências do Tópico
* ISO/IEC 8652:2012(E). *Ada Reference Manual: Language and Standard Libraries* (Seção 6.4 - Subprogram Calls). Geneva: ISO, 2012.
* ISO/IEC 14882:2017. *Programming Languages - C++* (Cláusula 11.3.6 - Default Arguments). Geneva: ISO, 2017.
* SEBESTA, Robert W. *Concepts of Programming Languages*. 11. ed. Pearson, 2016.