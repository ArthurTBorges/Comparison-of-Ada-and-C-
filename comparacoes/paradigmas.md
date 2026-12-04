# Paradigmas: Ada 95 e C++20

## Ada 95

Ada 95 é uma linguagem multiparadigma, embora sua base seja principalmente imperativa e procedural. Um programa pode ser dividido em procedimentos e funções, que modificam dados e executam comandos em uma ordem definida. A linguagem também oferece estruturas tradicionais como condicionais, laços e atribuições.

A programação modular tem grande importância em Ada. Os pacotes permitem agrupar tipos, constantes e subprogramas relacionados. Normalmente, a especificação de um pacote apresenta sua interface, enquanto o corpo contém a implementação. Essa separação ajuda a esconder detalhes e permite modificar a implementação sem alterar o código que utiliza o pacote.

Ada 95 também oferece orientação a objetos. Os tipos marcados podem ser estendidos, e suas operações primitivas podem realizar despacho dinâmico. Isso permite herança e polimorfismo, embora a sintaxe seja diferente da sintaxe baseada em classes encontrada em C++.

A programação genérica é realizada por unidades genéricas. Uma unidade genérica declara os tipos, valores ou operações de que necessita e depois é instanciada com argumentos concretos. As dependências da unidade ficam explícitas em sua declaração.

A concorrência faz parte da própria linguagem. Tasks representam atividades que podem ser executadas concorrentemente. Entradas e rendezvous permitem comunicação e sincronização, enquanto protected objects controlam o acesso a dados compartilhados.

Apesar de reunir diferentes paradigmas, Ada mantém um estilo relativamente uniforme. Os recursos são organizados em torno de tipos fortes, interfaces explícitas e construção estruturada de programas.

## C++20

C++20 também é multiparadigma. A linguagem pode ser usada de maneira procedural, com funções e estruturas de controle semelhantes às de C. Esse estilo ainda é comum em programas pequenos e em partes de sistemas que não precisam de objetos.

A orientação a objetos é fornecida por classes, encapsulamento, herança e funções virtuais. Uma classe pode reunir estado e comportamento, enquanto chamadas virtuais permitem escolher uma implementação durante a execução.

A programação genérica é um dos recursos mais importantes de C++. Templates permitem criar funções e tipos que operam com diferentes argumentos. Em C++20, conceitos podem declarar restrições para esses argumentos, tornando parte dos requisitos mais clara e melhorando os diagnósticos do compilador.

C++ também oferece recursos associados ao estilo funcional. Expressões lambda permitem criar funções localmente, e funções podem ser armazenadas, recebidas como argumentos e utilizadas por algoritmos da biblioteca padrão. Recursos como `constexpr` permitem que determinados cálculos sejam realizados durante a compilação.

A concorrência é oferecida principalmente por componentes da biblioteca padrão, como threads, mutexes, variáveis atômicas e futures. Diferentemente de Ada, o modelo básico de concorrência não utiliza uma construção equivalente a task integrada à sintaxe central da linguagem.

A variedade de recursos permite que diferentes equipes adotem estilos muito diferentes. Essa liberdade é útil, mas exige convenções para evitar que muitos paradigmas sejam misturados de forma difícil de compreender.

## Comparação

Ada 95 organiza seus paradigmas ao redor de uma estrutura modular e explícita. Isso facilita identificar interfaces e responsabilidades, mas pode exigir mais declarações. C++20 oferece maior liberdade para combinar programação procedural, orientação a objetos, templates e técnicas funcionais. Isso aumenta a expressividade, mas também aumenta a quantidade de conceitos que o programador precisa dominar.

Na programação genérica, Ada exige que os parâmetros e as operações necessárias sejam declarados na unidade genérica. C++ oferece templates mais flexíveis e um sistema amplo de programação em tempo de compilação. O equilíbrio está entre dependências explícitas e maior poder de abstração.

Na concorrência, Ada possui construções próprias da linguagem, enquanto C++ depende principalmente de sua biblioteca. Ada oferece um modelo mais integrado. C++ permite combinar primitivas de biblioteca com diferentes arquiteturas e bibliotecas externas.

## Fontes

- Ada 95 Rationale. [System Construction and Multitasking](https://www.adaic.org/resources/add_content/standards/95rat/rat95html/rat95-p1-3.html).
- Ada 95 Rationale. [Object-Oriented Programming](https://www.adaic.org/resources/add_content/standards/95rat/rat95html/rat95-p2-4.html).
- Ada 95 Reference Manual, seções 3.9, 7, 9 e 12.
- ISO C++ Committee. [C++20 working draft N4861](https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2020/n4861.pdf).
- ISO C++ Foundation. [Standard C++](https://isocpp.org/).
