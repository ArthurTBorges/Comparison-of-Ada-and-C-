# Ada 95 e C++11/14 — comparação dos tópicos 7 a 9

A comparação cobre **tipos primitivos**, **representação dos tipos** e **tipos compostos**. O guia *Ada 95 Quality and Style* e o livro *Effective Modern C++* foram utilizados como referência biblográfica e a análise individual de cada linguagem, sob a luz destes tópicos está em ADA/tipos e C++/tipos.

## 7. Tipos primitivos

Em Ada 95, o termo **escalar** reúne os tipos discretos (inteiros e enumerações) e os reais (ponto flutuante e ponto fixo). Em C++, os **tipos fundamentais** incluem os aritméticos (integrais e de ponto flutuante), `void` e `std::nullptr_t`. A classificação importa para as enumerações. Uma enumeração é discreta e escalar em Ada e constitui um tipo composto em C++. (Guia Ada, p. 258, remissões ao manual; N4140, §§ 3.9.1–3.9.2.)

| Família | Ada 95 | C++11/14 | Referências |
| --- | --- | --- | --- |
| Inteiros com sinal | `Integer` é predefinido e tem faixa dependente da implementação. `type Dia is range 1 .. 366;` cria um tipo inteiro cujo primeiro subtipo tem limites explícitos. | `signed char`, `short`, `int`, `long` e `long long` oferecem faixas que dependem da implementação, respeitadas as garantias da linguagem. | Guia Ada, pp. 43 e 149–150; Meyers, pp. 49–51; N4140, § 3.9.1. |
| Modulares e sem sinal | `type Octeto is mod 2 ** 8;` escolhe módulo 256 e valores de 0 a 255. Também há operadores bit a bit como `and` e `or`. | A aritmética de um tipo sem sinal é módulo 2 elevado à quantidade de bits de valor quando a operação é efetuada nesse tipo. Tipos estreitos podem sofrer promoção antes da operação. | Guia Ada, pp. 82–83 e 234; N4140, §§ 3.9.1 e 5. |
| Booleanos | `Boolean` é a enumeração de `False` e `True`. `and then` e `or else` fazem curto-circuito. | `bool` é integral, tem valores `false` e `true` e pode participar de promoções integrais. Os operadores lógicos embutidos `&&` e `\|\|` fazem curto-circuito. | Guia Ada, pp. 84–85 e 258; Meyers, pp. 43–44; N4140, §§ 3.9.1, 4.5 e 5.14–5.15. |
| Caracteres | `Character` e `Wide_Character` são enumerações. Literais como `'A'` podem ser relacionados à sua posição ordinal por `'Pos` e `'Val`. | `char`, `signed char` e `unsigned char` são tipos distintos. A faixa de `char` simples segue a escolha da implementação. Também existem `wchar_t`, `char16_t` e `char32_t`. | Guia Ada, pp. 89, 196 e 258; Meyers, pp. 15–16; N4140, § 3.9.1. |
| Ponto flutuante | `Float` é predefinido. Uma declaração como `type Medida is digits 6;` solicita precisão de pelo menos seis dígitos decimais significativos. | `float`, `double` e `long double` fornecem níveis de precisão. Cada tipo da sequência tem precisão pelo menos igual à do anterior. | Guia Ada, pp. 149–152; Meyers, p. 51; N4140, § 3.9.1. |
| Ponto fixo | O ponto fixo ordinário usa `delta` e `range`. O ponto fixo decimal usa `delta` e `digits`, com `range` opcional. | Uma aplicação pode modelar valores em unidades inteiras, como centavos, com a escala definida no código. C++11/14 oferece ponto flutuante como tipo fundamental para números reais. A modelagem em centavos exige que a aplicação defina as regras de escala e arredondamento. | Guia Ada, pp. 153–154 e 258; N4140, § 3.9.1. |
| Enumerações | `type Estado is (Parado, Ativo, Concluido);` define literais em ordem declarada. | `enum class Estado { parado, ativo, concluido };` define nomes com escopo e impede conversão implícita para inteiro. O `enum` sem escopo admite promoções integrais conforme suas regras. | Guia Ada, pp. 43–44; Meyers, pp. 67–71; N4140, § 7.2. |
| Retorno ausente e valor nulo | Uma `procedure` representa uma operação sem retorno. `null` pode ser usado como valor de um tipo de acesso que o admita. | `void` expressa a ausência de retorno. `nullptr` é um literal de tipo `std::nullptr_t` conversível em valor de ponteiro nulo. | Guia Ada, p. 258, remissões ao manual; Meyers, pp. 58–60; N4140, §§ 3.9.1, 4.10 e 8.3.5. |

### 7.1. Restrições de domínio e conversões

Em Ada, `type` permite distinguir grandezas mesmo quando têm a mesma faixa. Já `subtype` conserva o tipo e pode acrescentar uma restrição. Um valor fora do intervalo de destino pode provocar `Constraint_Error` quando a checagem é executada. Os atributos `'First`, `'Last` e `'Range` dão acesso aos limites declarados. (Guia Ada, pp. 43, 70–71, 83 e 105–106.)

```ada
type Dia_Do_Ano is range 1 .. 366;
subtype Dia_Comum is Dia_Do_Ano range 1 .. 365;

Dia : Dia_Comum := Dia_Comum'First;  -- 1
```

Em C++, um alias como `using Dia = int;` preserva a identidade e a faixa de `int`. Para criar um domínio próprio com limites, pode-se definir um tipo de classe e validar os valores na sua construção. Para conversões aritméticas, a inicialização com chaves rejeita casos de estreitamento (*narrowing*), como `double` para `int`. A inicialização com `=` permite essa conversão e descarta a parte fracionária quando o valor truncado é representável. Chaves vazias produzem zero ou o valor correspondente para os tipos fundamentais apresentados no exemplo. (Meyers, pp. 49–52; N4140, §§ 4.9, 7.1.3, 8.5.4 e 9.)

```cpp
using Dia = int;
Dia dia{1};
double medida{3.75};
int parte_inteira = medida;  // 3
// int invalido{medida};    // erro de compilação
bool ativo{};                // false
```

## 8. Representação dos tipos

A faixa de valores, o tamanho do armazenamento, o alinhamento e a posição dos campos são propriedades distintas. Por exemplo, um inteiro de faixa pequena pode ocupar mais bits do que os necessários para representar seus valores, e uma estrutura pode conter preenchimento (*padding*) entre membros ou ao final. O preenchimento ajuda a atender ao alinhamento, inclusive quando vários objetos aparecem em um array. (Guia Ada, pp. 43–44 e 158–159; N4140, §§ 3.9, 3.11 e 5.3.3.)

| Propriedade | Ada 95 | C++11/14 | Referências |
| --- | --- | --- | --- |
| Tamanho | `T'Size` expressa tamanho em bits. A cláusula `for T'Size use 8;` especifica a representação pedida para o subtipo, sujeita ao suporte da implementação. | `sizeof(T)` informa o tamanho do objeto em bytes de C++, incluindo o preenchimento aplicável. `sizeof(char)` vale 1 e `CHAR_BIT` informa quantos bits há nesse byte. | Guia Ada, p. 158; N4140, §§ 1.7 e 5.3.3. |
| Unidades e alinhamento | A disposição de registro usa deslocamentos em unidades de armazenamento. `System.Storage_Unit` informa quantos bits há em cada unidade. | `alignof(T)` informa o requisito de alinhamento em bytes. `alignas(...)` permite solicitar um alinhamento suportado em uma declaração. | Guia Ada, pp. 158–159; N4140, §§ 3.11, 5.3.6 e 7.6.2. |
| Largura de inteiros | Tipos modulares definem o módulo e podem receber cláusula de tamanho. Para interface com outra linguagem, o guia indica `Interfaces` e seus pacotes filhos. | `<cstdint>` oferece nomes como `std::uint32_t` quando existe um tipo sem sinal com exatamente 32 bits. | Guia Ada, pp. 82–83, 158 e 231; Meyers, pp. 69–71 e 213; N4140, § 18.4.1. |
| Enumeração | Uma cláusula associa códigos internos aos literais. `'Pos` continua devolvendo a ordem declarada. | Pode-se atribuir valores aos enumeradores e especificar o tipo subjacente. O padrão para `enum class` é `int`. Em `enum` sem escopo e sem base declarada, a escolha segue as regras da implementação e da linguagem. | Guia Ada, pp. 43–44, 89 e 158; Meyers, pp. 69–71; N4140, § 7.2. |
| Campos e compactação | Uma cláusula de registro descreve posições. `at` indica o deslocamento em unidades de armazenamento e `range` delimita os bits. `pragma Pack` solicita disposição mais compacta e pode afetar o custo das fatias. | Um campo de bits, como `unsigned versao : 4;`, indica sua largura. A alocação e a ordem dos campos dependem da implementação. | Guia Ada, pp. 158–160; Meyers, pp. 213–214; N4140, § 9.6. |

### 8.1. Ordem lógica e códigos de enumeração

Nos dois trechos, o estado ativo recebe o código 16. Em Ada, `Estado'Pos (Ativo)` vale 1 por ser o segundo literal. Em C++, `static_cast<int>(Estado::ativo)` devolve o valor atribuído ao enumerador, 16. A base `std::uint8_t` pressupõe que a implementação ofereça esse tipo de largura exata. (Guia Ada, pp. 43–44, 89 e 158; Meyers, pp. 69–71; N4140, §§ 7.2 e 18.4.1.)

```ada
type Estado is (Parado, Ativo, Concluido);
for Estado use (Parado => 0, Ativo => 16, Concluido => 32);
for Estado'Size use 8;

Posicao : constant Integer := Estado'Pos (Ativo);  -- 1
```

```cpp
#include <cstdint>

enum class Estado : std::uint8_t { parado = 0, ativo = 16, concluido = 32 };
const int codigo = static_cast<int>(Estado::ativo);  // 16
```

### 8.2. Dois campos de quatro bits

A cláusula Ada solicita posições específicas para os dois campos. O trecho C++ declara a largura de cada campo e deixa a disposição física a cargo da implementação. Para um cabeçalho de protocolo, a largura dos campos, a ordem dos bytes e as regras de disposição precisam coincidir com o formato exigido na plataforma de destino. (Guia Ada, pp. 158–159; Meyers, pp. 213–214; N4140, §§ 3.9 e 9.6.)

```ada
type Nibble is mod 2 ** 4;

type Cabecalho is record
   Versao : Nibble;
   Codigo : Nibble;
end record;

for Cabecalho use record
   Versao at 0 range 0 .. 3;
   Codigo at 0 range 4 .. 7;
end record;
```

```cpp
struct Cabecalho {
    unsigned versao : 4;
    unsigned codigo : 4;
};
```

C++ restringe o uso do endereço de campos de bits. Uma referência constante ligada ao valor de um campo pode referir-se a uma cópia temporária, o que afeta seu uso em chamadas com encaminhamento perfeito. Em outro caso de representação compacta, `std::vector<bool>` usa um objeto intermediário (*proxy*) para acessar elementos mutáveis. `bool valor = bits[0];` copia o valor lógico, enquanto `auto valor = bits[0];` pode preservar a ligação com o armazenamento do vetor. (Meyers, pp. 43–47 e 213–214; N4140, § 9.6.)

## 9. Tipos compostos

Ada 95 usa **arrays** e **registros** para compor dados. C++ adota uma categoria formal mais ampla, que inclui arrays, funções, ponteiros, referências, classes, uniões, enumerações e ponteiros para membros não estáticos. Contêineres como `std::array`, `std::vector` e `std::tuple` são tipos de classe fornecidos pela biblioteca padrão. (Guia Ada, pp. 75–77 e 258; N4140, §§ 3.9.2 e 23; Meyers, pp. 16–17, 56 e 71–73.)

### 9.1. Arrays e contêineres

| Aspecto | Ada 95 | C++11/14 | Referências |
| --- | --- | --- | --- |
| Índices | Os índices são discretos e podem ter limites diferentes de 0 ou 1. Também podem pertencer a um tipo de enumeração. | Para um array nativo com `N` elementos, as posições válidas vão de 0 a `N - 1`. | Guia Ada, pp. 75, 83–84 e 87; Meyers, pp. 15–17; N4140, § 8.3.4. |
| Limites e tamanho | `range <>` permite definir os limites em um subtipo ou objeto. `'First`, `'Last`, `'Range` e `'Length` consultam os limites e a quantidade de elementos. | O tamanho de um array nativo de extensão conhecida faz parte do tipo. Em muitos contextos há conversão para ponteiro ao primeiro elemento. Parâmetros escritos como `int a[3]` são ajustados para `int*`. Uma referência `int (&a)[3]` preserva a extensão. | Guia Ada, pp. 83–84, 87 e 258; Meyers, pp. 15–17; N4140, §§ 8.3.4–8.3.5. |
| Composição e seleção | Há arrays multidimensionais e fatias de arrays unidimensionais. Um agregado pode nomear índices e usar `others` para os componentes restantes. | Arrays multidimensionais nativos são arrays de arrays. A inicialização com chaves permite fornecer elementos por ordem. | Guia Ada, pp. 75–76, 83–84, 87, 94 e 227; N4140, §§ 8.3.4 e 8.5.1. |
| Coleções de tamanho fixo e variável | Objetos de um mesmo tipo de array com limites em aberto podem ser declarados com extensões diferentes. Cada objeto declara ou recebe seus limites. | `std::array<T, N>` armazena `N` elementos no próprio contêiner. `std::vector<T>` oferece tamanho variável durante o uso. | Guia Ada, pp. 75, 83–84 e 227; Meyers, pp. 16–17, 56 e 204–205; N4140, § 23.3.6. |

Nos trechos abaixo, os três elementos têm os mesmos valores. O número 9 ocupa o índice 4 em Ada e a posição 1 em C++. O laço Ada usa o intervalo do objeto. O laço C++ percorre os elementos por referência. (Guia Ada, pp. 75–76 e 83–84; Meyers, pp. 15–17; N4140, § 6.5.4.)

```ada
procedure Atualizar is
   type Vetor is array (Positive range <>) of Integer;
   Notas : Vetor (3 .. 5) := (3 => 7, 4 => 9, 5 => 8);
begin
   for I in Notas'Range loop
      Notas (I) := Notas (I) + 1;
   end loop;
end Atualizar;
```

```cpp
#include <array>

void atualizar() {
    std::array<int, 3> notas{{7, 9, 8}};
    for (int& nota : notas) {
        ++nota;
    }
}
```

A forma de inicialização também altera o significado de certas expressões em C++. `std::vector<int> a(10, 20);` cria dez elementos com valor 20. `std::vector<int> b{10, 20};` cria dois elementos com os valores 10 e 20. (Meyers, p. 56; N4140, § 23.3.6.)

### 9.2. Registros, estruturas e classes

Um `record` Ada e uma `struct` C++ são adequados para agrupar campos nomeados de tipos iguais ou diferentes. Ambos permitem selecionar campos com ponto. Os agregados Ada oferecem associações nomeadas com `=>`. Para o agregado C++11/14 do exemplo, os valores são associados pela ordem dos membros. `class` e `struct` definem tipos de classe em C++, com acesso a membros privado por padrão em `class` e público em `struct`. Em Ada, `tagged record` permite extensão e despacho dinâmico. Em C++, classes podem usar herança e funções virtuais para oferecer essas capacidades. Um registro ou uma classe também pode conter outro tipo como um de seus campos. (Guia Ada, pp. 71, 75–77, 94 e 202–204; Meyers, pp. 100–101; N4140, §§ 8.5.1, 9–11.)

```ada
type Ponto is record
   X : Integer;
   Y : Integer;
end record;

P : Ponto := (X => 2, Y => 5);
```

```cpp
struct Ponto {
    int x;
    int y;
};

Ponto p{2, 5};
```

C++ também oferece `std::tuple<Ts...>` para reunir valores heterogêneos acessados por posição, por exemplo `std::get<0>(dados)`. Um registro Ada ou uma estrutura C++ permite dar nomes de domínio aos componentes quando o significado de cada campo precisa aparecer no acesso. (Guia Ada, pp. 75–77; Meyers, pp. 71–73.)

### 9.3. Discriminantes, variantes e uniões

Em Ada, um discriminante pode controlar os limites de um componente, como `Texto : String (1 .. Comprimento)`, ou selecionar os campos da parte variante. No exemplo abaixo, `Sucesso` define qual campo existe para cada resultado. (Guia Ada, pp. 75–77, 94 e 227.)

```ada
type Resultado (Sucesso : Boolean) is record
   case Sucesso is
      when True  => Valor : Integer;
      when False => Codigo_Erro : Natural;
   end case;
end record;

Acerto : constant Resultado := (Sucesso => True, Valor => 42);
Falha  : constant Resultado := (Sucesso => False, Codigo_Erro => 1);
```

Em C++11/14, uma `union` faz seus membros compartilharem armazenamento. Em geral, no máximo um membro de dados está ativo por vez. Para modelar o mesmo resultado, uma estrutura pode combinar um campo indicador com a união. Nesse modelo, as operações do tipo precisam manter o indicador coerente com o membro ativo e consultar o indicador antes da leitura. Em Ada, essa relação faz parte da declaração do registro variante. (Guia Ada, pp. 75–77 e 94; N4140, § 9.5.)

### 9.4. Outras categorias compostas em C++

| Categoria | Papel e comparação | Referências |
| --- | --- | --- |
| Função | O tipo de função inclui os tipos dos parâmetros e do retorno. Uma função pode ser designada por ponteiro ou referência. Ada distingue procedimentos e funções e admite tipos de acesso a subprogramas. | Guia Ada, p. 258, remissões ao manual; Meyers, pp. 17–18; N4140, § 8.3.5. |
| Ponteiro | Um ponteiro C++ pode designar um objeto ou uma função, de acordo com o seu tipo, e pode conter um valor nulo. O conceito mais próximo em Ada é o tipo de acesso. | Guia Ada, p. 258, remissões ao manual; Meyers, pp. 12–13 e 58–60; N4140, § 3.9.2. |
| Referência | C++ tem referências lvalue (`T&`) e rvalue (`T&&`). Em contextos específicos de dedução, `T&&` pode atuar como referência de encaminhamento. | Meyers, pp. 10–14 e 164–167; N4140, § 8.3.2. |
| Ponteiro para membro | `int Ponto::* coord = &Ponto::x;` designa um membro de dados não estático. A expressão `p.*coord` seleciona esse membro em um objeto. | N4140, §§ 5.5 e 8.3.3. |

## Conclusão

A diferença aparece já na declaração do domínio. Ada 95 permite expressar faixas, módulos, precisão decimal solicitada e limites de índices diretamente nos tipos e subtipos. Em C++11/14, as famílias fundamentais, as classes e os contêineres oferecem mecanismos distintos para definir essas propriedades. Na representação, Ada pode especificar posições de campos por cláusula, enquanto o campo de bits C++ especifica a largura e deixa a disposição à implementação. Na composição, o discriminante Ada incorpora à declaração a relação entre o estado do objeto e os campos da variante. Com uma união C++11/14 acompanhada de indicador, essa relação é mantida pelas operações do tipo. (Guia Ada, pp. 43, 75–77, 149–154 e 158–160; Meyers, pp. 16–17, 49–56 e 213–214; N4140, §§ 3.9.1, 9.5 e 9.6.)

## Referências bibliográficas

- SOFTWARE PRODUCTIVITY CONSORTIUM. *Ada 95 Quality and Style: guidelines for professional programmers*. Version 01.00.10. Herndon, VA: Software Productivity Consortium, out. 1995. Documento SPC-94093-CMC, preparado para o Department of Defense Ada Joint Program Office.
- MEYERS, Scott. *Effective Modern C++: 42 specific ways to improve your use of C++11 and C++14*. 1. ed. Sebastopol: O’Reilly Media, 2015. ISBN 978-1-491-90399-5.
- ISO/IEC JTC 1/SC 22/WG 21. *Working Draft, Standard for Programming Language C++*. Documento N4140, 2014. [Índice por seção](https://timsong-cpp.github.io/cppwp/n4140/).

