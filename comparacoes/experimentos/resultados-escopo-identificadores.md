# Resultados dos experimentos de identificadores e escopo

Os experimentos foram executados em 2 de dezembro de 2026 dentro da imagem Docker do projeto. O repositório foi montado como somente leitura, e os arquivos gerados pela compilação foram mantidos em uma pasta temporária do contêiner.

## Ambiente

```text
Sistema do contêiner: Debian GNU/Linux 12, imagem bookworm-slim
Arquitetura: x86_64
GNATMAKE: 12.2.0
G++: 12.2.0
```

Os programas Ada foram compilados em modo Ada 95. Os programas C++ foram compilados em modo C++20.

## Identificadores em Ada 95

Comando equivalente utilizado:

```bash
gnatmake -gnat95 identificadores.adb -o identificadores
./identificadores
```

A compilação foi concluída sem erros. A saída observada foi:

```text
Resultado em Ada: 15
```

O programa utiliza `Total_Soma` na declaração e `total_soma` dentro da expressão. A compilação confirma que as duas grafias identificam a mesma entidade, pois Ada não diferencia maiúsculas e minúsculas em identificadores.

## Identificadores em C++20

Comando equivalente utilizado:

```bash
g++ -std=c++20 -Wall -Wextra identificadores.cpp -o identificadores
./identificadores
```

A compilação foi concluída sem erros ou avisos. A saída observada foi:

```text
Resultado em C++: 35
```

O resultado usa os valores de `Total_Soma` e `total_soma`. A compilação confirma que são duas entidades diferentes em C++, pois a linguagem diferencia maiúsculas e minúsculas.

## Escopo em Ada 95

Comando equivalente utilizado:

```bash
gnatmake -gnat95 escopo.adb -o escopo
./escopo
```

A compilação foi concluída sem erros. A saída observada foi:

```text
Externo antes: 10
Interno: 20
Externo depois: 10
```

Dentro do bloco interno, a declaração local de `X` oculta a declaração externa. Depois do bloco, o nome volta a representar o objeto externo.

## Escopo em C++20

Comando equivalente utilizado:

```bash
g++ -std=c++20 -Wall -Wextra -Wshadow escopo.cpp -o escopo
./escopo
```

A compilação foi concluída. O G++ apresentou o aviso esperado de que a variável interna `x` oculta uma variável local anterior. A saída observada foi:

```text
Externo antes: 10
Interno: 20
Externo depois: 10
```

O aviso foi produzido pela opção `-Wshadow`. O sombreamento é permitido por C++20, mas o diagnóstico ajuda a identificar uma situação que pode prejudicar a manutenção.

## Conclusão

Os resultados confirmam as diferenças descritas na análise. Ada trata grafias que diferem apenas pela capitalização como o mesmo identificador, enquanto C++ cria entidades diferentes. As duas linguagens utilizam escopo léxico e permitem que uma declaração interna oculte temporariamente uma declaração externa.
