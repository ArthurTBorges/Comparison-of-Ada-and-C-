# Contexto histórico: Ada 95 e C++20

## Ada 95

Ada surgiu de uma iniciativa do Departamento de Defesa dos Estados Unidos. Na década de 1970, o órgão utilizava muitas linguagens diferentes em seus sistemas, o que dificultava a manutenção, o reaproveitamento de programas e o treinamento das equipes. Em 1974, foi iniciado um programa para definir os requisitos de uma linguagem comum. A versão final desses requisitos foi publicada em 1978.

Após a avaliação de diferentes propostas, foi escolhida a linguagem desenvolvida pela equipe liderada por Jean Ichbiah, da empresa francesa CII Honeywell Bull. O nome Ada foi dado em homenagem a Ada Lovelace. O primeiro padrão foi concluído em 1983 e passou a ser conhecido posteriormente como Ada 83.

Ada foi projetada para a construção de sistemas grandes, de longa duração e com necessidades rigorosas de confiabilidade. Por isso, recebeu recursos como tipagem forte, verificações de restrições, modularização por pacotes, tratamento de exceções e concorrência integrada à linguagem. Entre seus principais domínios estavam sistemas militares, embarcados, aeroespaciais e de tempo real.

Durante a década de 1990, a linguagem passou por uma revisão liderada por Tucker Taft. O resultado foi Ada 95, publicada como padrão internacional em 1995. Essa revisão manteve os objetivos de confiabilidade e manutenção, mas adicionou recursos de orientação a objetos, melhorou a programação em grande escala e ampliou o suporte a sistemas de tempo real e distribuídos.

Neste trabalho, Ada 95 representa a versão histórica. Ela será compilada com GNAT no modo `-gnat95`.

## C++20

O desenvolvimento de C++ foi iniciado por Bjarne Stroustrup nos Bell Labs em 1979. O projeto foi chamado inicialmente de C with Classes, pois pretendia acrescentar classes e outros recursos de abstração à linguagem C sem abandonar sua eficiência e sua proximidade com o hardware.

O nome C++ começou a ser utilizado em 1983, e a primeira implementação comercial foi lançada em 1985. A linguagem continuou evoluindo e recebeu recursos como funções virtuais, templates, exceções, biblioteca padrão, semântica de movimento, expressões lambda e programação em tempo de compilação.

C++ foi projetada para permitir abstrações de alto nível sem impor custos desnecessários aos programas que não as utilizam. Ao mesmo tempo, preservou muitos recursos de C e manteve a possibilidade de controlar memória, representação de dados e recursos do sistema. Isso contribuiu para sua utilização em sistemas operacionais, jogos, navegadores, ferramentas, bibliotecas e aplicações que exigem alto desempenho.

C++20 é uma revisão publicada em 2020. Entre suas adições estão conceitos, ranges, corrotinas e módulos, embora a disponibilidade completa de alguns recursos dependa do compilador utilizado. Neste trabalho, C++20 representa a versão contemporânea e será compilada com G++ usando `-std=c++20`.

## Comparação

As origens das duas linguagens ajudam a explicar suas diferenças. Ada foi criada a partir de requisitos formais para sistemas grandes e críticos. Por isso, suas regras procuram tornar erros mais difíceis de cometer e facilitar a leitura e a manutenção. A vantagem é uma linguagem com verificações e interfaces explícitas. A desvantagem é a maior quantidade de declarações e uma sintaxe mais extensa.

C++ cresceu de maneira incremental a partir de C. Sua evolução procurou preservar compatibilidade, desempenho e controle, enquanto novos mecanismos de abstração eram adicionados. A vantagem é a liberdade de escolher diferentes estilos e níveis de abstração. A desvantagem é a convivência de recursos de épocas diferentes, que torna a linguagem mais complexa.

O principal equilíbrio está entre a segurança e a previsibilidade incorporadas ao projeto de Ada e a flexibilidade e o controle oferecidos por C++. Isso não significa que uma linguagem seja simplesmente melhor que a outra. Cada uma prioriza necessidades diferentes e pode ser mais adequada dependendo do domínio do sistema.

## Fontes

- Ada Resource Association. [Ada Overview](https://www.adaic.org/advantages/ada-overview/).
- Ada Resource Association. [Ada 95 Documents](https://www.adaic.org/ada-resources/standards/ada-95-documents/).
- Ada 95 Rationale. [System Construction](https://www.adaic.org/resources/add_content/standards/95rat/rat95html/rat95-p1-3.html).
- ISO C++ Foundation. [The history of C++](https://isocpp.org/wiki/faq/big-picture#invention).
- ISO C++ Committee. [C++20 working papers](https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2020/).
