# Escopo: Ada 95 e C++20

Escopo é a região do programa na qual uma declaração pode ser utilizada para referenciar uma entidade. Ada 95 e C++20 utilizam principalmente escopo estático, também chamado de escopo léxico. Isso significa que a relação entre um uso de nome e sua declaração é determinada pela estrutura do código, e não pela ordem em que as funções são chamadas durante a execução.

## Ada 95

Em Ada, declarações aparecem dentro de regiões como subprogramas, pacotes, blocos, tasks e unidades genéricas. O escopo de uma declaração normalmente se estende por uma parte da região declarativa que a contém.

Escopo e visibilidade não são exatamente a mesma coisa. Uma entidade pode estar dentro de seu escopo, mas seu nome pode não estar diretamente visível. Isso acontece, por exemplo, quando uma declaração interna oculta outra declaração de mesmo nome.

O exemplo a seguir mostra esse comportamento:

```ada
with Ada.Text_IO; use Ada.Text_IO;

procedure Escopo is
   X : Integer := 10;
begin
   Put_Line ("Externo antes:" & Integer'Image (X));

   declare
      X : Integer := 20;
   begin
      Put_Line ("Interno:" & Integer'Image (X));
   end;

   Put_Line ("Externo depois:" & Integer'Image (X));
end Escopo;
```

Dentro do bloco iniciado por `declare`, o nome `X` representa a variável interna, que contém 20. Quando o bloco termina, o nome volta a representar a variável externa, que contém 10.

Pacotes também controlam visibilidade. Uma cláusula `with` cria uma dependência e permite referenciar a unidade. Uma cláusula `use` pode tornar diretamente visíveis declarações que, sem ela, seriam escritas com um nome expandido, como `Pacote.Entidade`. O uso excessivo de `use` pode dificultar a identificação da origem de um nome.

## C++20

C++ possui escopos de bloco, função, classe, namespace, parâmetros e templates. Uma declaração feita dentro de um bloco pode ocultar uma declaração de mesmo nome que esteja em um escopo externo.

O mesmo experimento pode ser escrito da seguinte forma:

```cpp
#include <iostream>

int main() {
    int x = 10;
    std::cout << "Externo antes: " << x << '\n';

    {
        int x = 20;
        std::cout << "Interno: " << x << '\n';
    }

    std::cout << "Externo depois: " << x << '\n';
}
```

Dentro do bloco interno, `x` representa a variável que contém 20. Fora dele, `x` volta a representar a variável que contém 10. O compilador G++ pode avisar sobre esse sombreamento quando a opção `-Wshadow` é utilizada, embora o comportamento seja permitido pela linguagem.

Namespaces e classes também criam regiões próprias. O operador `::` permite qualificar um nome, como em `biblioteca::funcao`. Declarações e diretivas `using` afetam a maneira como nomes são encontrados.

É importante observar que `#include` não cria um escopo. Ele realiza inclusão textual antes da compilação. C++20 também define módulos e a instrução `import`, mas o suporte deve ser verificado na versão do compilador usada pelo grupo.

## Comparação

As duas linguagens utilizam escopo léxico, o que permite compreender e verificar nomes a partir da estrutura do programa. Essa escolha favorece previsibilidade e análise durante a compilação.

Ada diferencia de maneira explícita o escopo de uma declaração e os pontos onde ela está visível. Pacotes, partes privadas e nomes expandidos oferecem controle detalhado, mas podem exigir mais qualificações. C++ oferece blocos, classes, namespaces e outras formas de organização. Essa flexibilidade facilita a integração de diferentes estilos de código, mas suas regras de busca de nomes podem se tornar complexas em programas com sobrecarga e templates.

O sombreamento é possível nas duas linguagens. Ele permite reutilizar nomes locais, mas pode confundir o leitor. Por isso, mesmo quando permitido, deve ser utilizado com cuidado.

## Resultado observado

Os dois exemplos foram compilados e executados no contêiner. Ambos apresentaram a mesma sequência:

```text
Externo antes: 10
Interno: 20
Externo depois: 10
```

Os códigos estão em `ADA/escopo/escopo.adb` e `C++/escopo/escopo.cpp`. As versões das ferramentas, os comandos e as saídas completas estão registrados em `comparacoes/experimentos/resultados-escopo-identificadores.md`.

## Fontes

- Ada 95 Reference Manual. [Scope of Declarations](https://www.adaic.org/resources/add_content/standards/95lrm/ARM_HTML/RM-8-2.html).
- Ada 95 Reference Manual. [Visibility](https://www.adaic.org/resources/add_content/standards/95lrm/ARM_HTML/RM-8-3.html).
- Ada 95 Reference Manual, seções 5.6, 7.1 e 8.4.
- ISO C++ Committee. [C++20 working draft N4861](https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2020/n4861.pdf), seções sobre escopo e busca de nomes.
- GNU Project. [Warning Options](https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html).
