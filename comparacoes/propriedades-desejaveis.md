# Propriedades desejáveis: Ada 95 e C++20

Esta análise considera quatro propriedades: legibilidade, confiabilidade, eficiência e modificabilidade. Essas propriedades não dependem apenas da linguagem. Elas também são influenciadas pelo programador, pelo compilador, pelas bibliotecas e pelo domínio da aplicação.

## Ada 95

### Legibilidade

Ada procura tornar a estrutura do programa visível no próprio texto. A linguagem utiliza palavras como `begin`, `end if` e `end loop`, além de usar `:=` para atribuição e `=` para igualdade. Parâmetros podem ser associados pelo nome, e os modos `in`, `out` e `in out` mostram a direção dos dados em uma chamada.

Essas escolhas podem facilitar a leitura porque reduzem a quantidade de informações implícitas. Também ajudam a diferenciar construções parecidas, como atribuição e comparação. A desvantagem é a maior extensão do código, já que diversas estruturas precisam ser escritas de maneira explícita.

### Confiabilidade

Ada possui tipagem forte e permite criar tipos e subtipos adequados ao domínio do problema. Um subtipo pode limitar os valores aceitos por um objeto. Por exemplo:

```ada
subtype Percentual is Integer range 0 .. 100;
Taxa : Percentual := 120;
```

O valor está fora do intervalo permitido. Quando essa violação é verificada durante a execução, Ada levanta `Constraint_Error`. Se o valor puder ser determinado durante a compilação, o compilador também pode apresentar um erro ou aviso antes da execução.

Conversões entre tipos distintos normalmente precisam ser explícitas. Isso reduz algumas combinações acidentais de dados. Ao mesmo tempo, o programador precisa criar os tipos corretos e compreender as exceções que podem resultar das verificações.

### Eficiência

Ada 95 pode ser compilada para código nativo e permite controlar detalhes de representação, tamanho e alinhamento. A linguagem também foi projetada para sistemas embarcados e de tempo real, nos quais previsibilidade e controle de recursos são importantes.

Algumas verificações, como testes de intervalo e de índice, podem acrescentar instruções durante a execução. Esse custo não deve ser analisado isoladamente, pois essas verificações também evitam que erros continuem silenciosamente. A decisão envolve equilibrar o custo da verificação com o risco e o custo de um resultado incorreto.

### Modificabilidade e reutilização

Os pacotes permitem separar a interface da implementação. A parte privada de um pacote pode esconder a representação de um tipo, permitindo alterá-la sem modificar todos os clientes. As unidades genéricas permitem reutilizar estruturas e algoritmos com tipos e operações diferentes.

Essa organização favorece manutenção e verificação de dependências. A desvantagem é a necessidade de criar mais unidades, especificações e declarações mesmo em programas relativamente pequenos.

## C++20

### Legibilidade

C++ permite escrever programas de maneira compacta. Inferência com `auto`, funções lambda, sobrecarga e algoritmos da biblioteca podem eliminar repetição e expressar uma operação em poucas linhas.

Essa concisão pode melhorar a leitura quando os recursos são conhecidos e usados de maneira consistente. Entretanto, o significado de uma expressão pode depender de sobrecarga, dedução de tipos, templates e conversões implícitas. A linguagem também permite diferentes estilos para realizar a mesma tarefa, o que torna importantes as convenções da equipe.

### Confiabilidade

C++ possui tipagem estática, constantes, exceções, RAII, smart pointers e containers que ajudam a controlar recursos e tempos de vida. No entanto, recursos de baixo nível permanecem disponíveis. Ponteiros brutos, conversões e acessos inválidos podem causar erros que não são impedidos automaticamente pela linguagem.

Um alias de tipo não cria uma nova restrição de valores:

```cpp
using Percentual = int;
Percentual taxa = 120;
```

Esse código é aceito. Para garantir o intervalo, o programador precisa criar uma classe ou função que realize a validação. C++ oferece os recursos para construir essa proteção, mas não a aplica automaticamente ao tipo inteiro.

### Eficiência

C++20 é normalmente compilada para código nativo e oferece controle direto de memória, representação e recursos. Templates e avaliação em tempo de compilação permitem criar abstrações sem necessariamente introduzir uma chamada ou objeto adicional durante a execução. A semântica de movimento pode evitar cópias desnecessárias.

Essa liberdade permite otimizações específicas, mas também transfere responsabilidade ao programador. A ausência de uma verificação pode melhorar um caminho de execução, mas pode transformar um erro detectável em comportamento indefinido.

### Modificabilidade e reutilização

Classes, namespaces, templates, conceitos e bibliotecas permitem organizar e reutilizar código. Templates são especialmente flexíveis e permitem especializações para diferentes tipos e situações. C++20 também define módulos, embora o suporte dependa do compilador utilizado.

A flexibilidade pode aumentar o reaproveitamento, mas templates complexos podem elevar o tempo de compilação e produzir diagnósticos difíceis. Cabeçalhos também podem expor detalhes que aumentam o acoplamento entre partes do programa.

## Comparação

Ada procura obter legibilidade e confiabilidade por meio de regras explícitas, tipos fortes e verificações. C++ oferece mecanismos seguros e abstrações modernas, mas preserva recursos de baixo nível e permite que a equipe escolha quanto controle e proteção deseja utilizar.

Em eficiência, as duas linguagens podem produzir código nativo. Não é correto afirmar que uma delas é sempre mais rápida. O resultado depende do algoritmo, das verificações habilitadas, das opções de otimização e da implementação. Ada aceita algum custo em troca de verificações automáticas. C++ oferece mais oportunidades para controlar ou evitar custos, mas exige maior cuidado.

Na manutenção, Ada favorece interfaces disciplinadas e separação entre especificação e corpo. C++ favorece diferentes formas de composição e programação genérica. O equilíbrio está entre uma estrutura mais rígida e previsível e uma estrutura mais flexível, porém potencialmente mais complexa.

## Fontes

- Ada 95 Reference Manual, seções 3.2, 3.5, 4.6, 7 e 11.
- Ada 95 Quality and Style Guide. [Packages](https://www.adaic.org/resources/add_content/docs/95style/html/sec_4/4-1-5.html).
- Ada 95 Rationale. [Overall Approach](https://www.adaic.org/resources/add_content/standards/95rat/rat95html/rat95-p2-1.html).
- ISO C++ Committee. [C++20 working draft N4861](https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2020/n4861.pdf).
- GNU Project. [C++20 Support in GCC](https://gcc.gnu.org/projects/cxx-status.html).
