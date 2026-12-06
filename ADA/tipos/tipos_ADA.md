# Ada 95 — Tipos primitivos, representação e tipos compostos

Este documento foi escrito com base em *Ada 95 Quality and Style: Guidelines for Professional Programmers*..

## 7. Tipos primitivos

Neste texto, «primitivos» reúne os **tipos escalares**. O índice de remissões do livro aponta para as seções do *Ada Reference Manual* sobre enumerações, caracteres, booleanos, inteiros e reais, incluindo ponto flutuante e ponto fixo. As páginas a seguir combinam essas remissões com as explicações e exemplos disponíveis no guia (p. 258, Apêndice A, *Map From Ada 95 Reference Manual to Guidelines*).

| Família | Como é usada em Ada 95 | Referência no livro |
| --- | --- | --- |
| Inteiro com sinal | `Integer` é um tipo predefinido. Uma declaração como `type Dia is range 1 .. 366;` cria um tipo distinto e explicita o intervalo do seu primeiro subtipo. O intervalo de `Integer` depende da implementação. | pp. 43 e 149–150, §§ 3.4.1 e 7.2.1 |
| Inteiro modular | `type Byte is mod 2 ** 8;` define valores de 0 a 255, com aritmética módulo 256. Assim, para um valor desse tipo, 255 mais 1 resulta em 0. Tipos modulares também oferecem operadores bit a bit como `and` e `or`. | pp. 82–83 e 234, §§ 5.4.8 e 10.6.3 |
| Enumeração | Uma declaração como `type Estado is (Parado, Ativo, Concluido);` define os valores por uma lista ordenada de literais. O guia recomenda nomes de enumeração para representar estados e categorias. | pp. 43–44, § 3.4.2 |
| Booleano | `Boolean` é a enumeração predefinida para `False` e `True`. As formas de curto-circuito `and then` e `or else` avaliam o operando direito somente quando ele pode alterar o resultado. | pp. 84–85, §§ 5.5.4–5.5.5, e p. 258, remissão à seção 3.5.3 do manual |
| Caractere | `Character` tem literais como `'A'`. O guia ilustra um intervalo de caracteres, de `'a'` a `'z'`, e os atributos `'Pos` e `'Val`, que relacionam um literal e sua posição na enumeração. `Wide_Character` também aparece entre os tipos com muitos valores possíveis. | pp. 89 e 196, §§ 5.6.3 e 8.4.7, e p. 258, remissão à seção 3.5.2 do manual |
| Ponto flutuante | `Float` é predefinido. Uma declaração como `type Medida is digits 6;` solicita precisão decimal de pelo menos seis dígitos significativos. O guia recomenda escolher a precisão conforme o cálculo e considerar a aproximação ao comparar resultados reais. | pp. 149–152, §§ 7.2.1–7.2.4 e 7.2.7 |
| Ponto fixo | A forma ordinária usa `delta` e `range`. A forma decimal usa `delta` e `digits` e pode acrescentar `range`. Em `type Valor is delta 0.01 digits 10 range 0.00 .. 500_000.00;`, o passo decimal é 0,01 e a faixa explícita limita os valores admitidos pelo primeiro subtipo. | pp. 153–154, § 7.2.8, e p. 258, remissão à seção 3.5.9 do manual |

**Tipo e subtipo.** `type` cria um tipo distinto. `subtype` dá um nome a um subtipo de um tipo existente e pode restringir os seus valores. Tipos distintos permitem ao compilador detectar trocas entre domínios como distância e duração. Um subtipo, por sua vez, é útil para restringir valores dentro do mesmo domínio. O guia recomenda explicitar intervalos significativos e usar `'First`, `'Last` e `'Range` quando o código depende dos limites declarados (pp. 43, 70–71 e 83, §§ 3.4.1, 5.3.1 e 5.5.1).

```ada
type Dia_Do_Ano is range 1 .. 366;
subtype Dia_Do_Ano_Comum is Dia_Do_Ano range 1 .. 365;

Dia : Dia_Do_Ano_Comum := Dia_Do_Ano_Comum'First;
```

### 7.1. Tipos distintos e conversão

A escolha entre declarar um tipo e declarar um subtipo afeta a compatibilidade das expressões. Dois subtipos de um mesmo tipo compartilham o tipo, mas podem aceitar intervalos diferentes. Tipos numéricos distintos exigem conversão explícita quando um valor de um deles precisa ser usado como valor do outro. A conversão pode falhar se o valor ficar fora do intervalo do subtipo de destino (pp. 43, 70–71 e 105–106, §§ 3.4.1, 5.3.1 e 5.9.6).

```ada
type Pontos is range 0 .. 100;
type Percentual is range 0 .. 100;
subtype Nota_Baixa is Pontos range 0 .. 59;

Prova : Nota_Baixa := 45;
Taxa  : Percentual := Percentual (Prova);
```

### 7.2. Posição e limites

Nos tipos discretos, `'First` e `'Last` dão os limites do subtipo. Para enumerações, `'Pos` dá a posição ordinal de um literal e `'Val` recupera o literal pela posição. Esses atributos permitem que o código use a ordem declarada sem depender dos códigos internos dos literais (pp. 43–44, 83 e 89, §§ 3.4.1–3.4.2, 5.5.1 e 5.6.3).

## 8. Representação dos tipos

A declaração de um tipo descreve os valores usados pelo programa. A representação física trata do tamanho, da codificação e da disposição desses valores. Ada oferece cláusulas de representação para controlar aspectos como o tamanho e a organização dos campos. O guia recomenda empregá-las quando uma interface externa, um dispositivo ou um requisito de projeto exige uma disposição específica. A representação escolhida pelo compilador pode variar conforme a implementação e as condições de compilação (pp. 43–44 e 158–159, §§ 3.4.2 e 7.6.1–7.6.2).

### 8.1. Codificação de enumerações e tamanho

Uma cláusula de representação de enumeração associa códigos inteiros aos literais. O código pode ser necessário em um protocolo ou dispositivo externo. A ordem lógica continua sendo a ordem dos literais na declaração. Por exemplo, `Estado'Pos (Ativo)` vale 1 no trecho abaixo, enquanto a representação de `Ativo` é 16. A cláusula de atributo `for Estado'Size use 8;` pede um tamanho de representação em bits para o subtipo. O suporte à representação solicitada deve ser confirmado na implementação (pp. 43–44, 103 e 158, §§ 3.4.2, 5.9.1 e 7.6.1, e p. 258, remissão à seção 3.5.5 do manual).

```ada
type Estado is (Parado, Ativo, Concluido);
for Estado use (Parado => 0, Ativo => 16, Concluido => 32);
for Estado'Size use 8;
```

### 8.2. Disposição de registros e compactação

Uma cláusula `for Tipo use record ... end record;` permite descrever a disposição dos campos. Em uma cláusula de componente, `at` indica o deslocamento em unidades de armazenamento e `range` indica as posições inicial e final dos bits a partir desse deslocamento. O guia menciona `System.Storage_Unit` para parametrizar cálculos que dependem do número de bits por unidade de armazenamento (pp. 158–159, §§ 7.6.1–7.6.2).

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

`pragma Pack` solicita uma disposição mais compacta dos componentes de um tipo composto. O guia mostra seu uso com um array de booleanos e discute o efeito que a compactação pode ter no desempenho de operações com fatias. Para interfaces com outras linguagens, recomenda usar `Interfaces` e seus pacotes filhos definidos pela linguagem (pp. 159–160 e 231, §§ 7.6.4 e 10.5.7).

### 8.3. Escolha do recurso

| Necessidade | Recurso | Referência no livro |
| --- | --- | --- |
| Associar estados a códigos usados por um dispositivo ou uma interface | Cláusula de representação de enumeração | pp. 43–44 e 158, §§ 3.4.2 e 7.6.1 |
| Especificar o tamanho da representação de um subtipo | Cláusula de atributo `'Size` | p. 158, § 7.6.1 |
| Fixar a posição de cada campo em um registro | Cláusula de representação de registro | pp. 158–159, §§ 7.6.1–7.6.2 |
| Solicitar compactação de componentes | `pragma Pack` | pp. 159–160, § 7.6.4 |
| Usar tipos próprios de uma interface com outra linguagem | Pacote `Interfaces` e pacotes filhos pertinentes | p. 231, § 10.5.7 |

## 9. Tipos compostos

### 9.1. Arrays

Um **array** agrega elementos de um mesmo subtipo de componente. Os índices são discretos. A declaração pode fixar os limites ou deixar que um subtipo ou objeto os determine, com a sintaxe `range <>`. Também é possível usar mais de uma dimensão, como em `array (1 .. 3, 1 .. 4) of Integer`. O guia mostra arrays indexados por intervalos inteiros e por tipos definidos pela aplicação (pp. 75, 83–84, 87 e 227, §§ 5.4.1–5.4.2, 5.5.1–5.5.2, 5.6.2 e 10.4.1–10.4.4).

```ada
type Vetor is array (Positive range <>) of Integer;
type Matriz is array (1 .. 3, 1 .. 4) of Integer;

Notas : Vetor (3 .. 5) := (3 => 7, 4 => 9, 5 => 8);
```

`Notas (4)` seleciona o elemento de índice 4. `Notas (3 .. 4)` é uma **fatia** do array unidimensional. Os atributos `'First`, `'Last`, `'Range` e `'Length` dão acesso aos limites, ao intervalo de índices e à quantidade de elementos. Ao percorrer um objeto, `Notas'Range` acompanha os limites efetivos do array, inclusive quando seu primeiro índice é diferente de 1 (pp. 83–84 e 87, §§ 5.5.1–5.5.2 e 5.6.2, e p. 258, remissão à seção 3.6.2 do manual).

### 9.2. Registros

Um **registro** reúne campos nomeados que podem ter tipos diferentes. A seleção de campo usa ponto, como em `P.X`. Um **agregado** fornece valores para vários componentes de uma vez. Associações nomeadas com `=>` deixam explícito qual valor inicializa cada campo. O guia recomenda agrupar dados relacionados e usar agregados para atribuir todos os campos em conjunto (pp. 75–77 e 94, §§ 5.4.2–5.4.4 e 5.6.10).

```ada
type Ponto is record
   X : Integer;
   Y : Integer;
end record;

P : Ponto := (X => 2, Y => 5);
```

Um **discriminante** parametriza o registro. Pode determinar o tamanho de um componente, como `Comprimento` abaixo, ou selecionar os campos presentes em uma parte variante escrita com `case`. O guia recomenda restringir o intervalo de um discriminante quando ele controla o tamanho de um array interno (pp. 75–77 e 227, §§ 5.4.1, 5.4.3 e 10.4.3).

```ada
subtype Limite is Natural range 0 .. 80;

type Linha (Comprimento : Limite) is record
   Texto : String (1 .. Comprimento);
end record;

Titulo : Linha := (Comprimento => 3, Texto => "Ada");
```

Registros podem conter outros registros. Com `tagged record`, o tipo também pode ser estendido com novos campos e participar de despacho dinâmico de operações. O guia distingue a composição por campos da extensão por herança e discute a extensão na descrição de tipos com etiqueta (*tagged types*) (pp. 71, 77 e 202–204, §§ 5.3.1, 5.4.4 e 9.2.1–9.2.2).

### 9.3. Agregados e iteração

Em um agregado de array, associações nomeadas indicam os índices que recebem cada valor. `others` atribui o mesmo valor aos índices restantes. Ao percorrer o objeto, a faixa `'Range` evita repetir seus limites no laço. No exemplo, `Valores` tem os índices 3, 4, 5 e 6, com os valores iniciais 10, 0, 0 e 0 (pp. 75–76, 83–84 e 94, §§ 5.4.2, 5.5.1–5.5.2 e 5.6.10).

```ada
procedure Atualizar is
   type Vetor is array (Positive range <>) of Integer;
   Valores : Vetor (3 .. 6) := (3 => 10, others => 0);
begin
   for I in Valores'Range loop
      Valores (I) := Valores (I) + 1;
   end loop;
end Atualizar;
```

### 9.4. Registro variante

Uma parte variante organiza campos que só fazem sentido em certos estados. No exemplo, o discriminante `Sucesso` determina se o registro possui o campo `Valor` ou o campo `Codigo_Erro`. Cada agregado indica o discriminante e o campo da variante correspondente (pp. 75–77 e 94, §§ 5.4.3–5.4.4 e 5.6.10).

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

## Referência bibliográfica

SOFTWARE PRODUCTIVITY CONSORTIUM. **Ada 95 Quality and Style**: guidelines for professional programmers. Version 01.00.10. Herndon, VA: Software Productivity Consortium, out. 1995. Documento SPC-94093-CMC, preparado para o Department of Defense Ada Joint Program Office. Dados bibliográficos conferidos na folha de rosto (folha 3 do PDF).

## Uso de I.A.

O ChatGpt foi utilizado para revisão ortográfica, de coesão e corência, e como agente de formatação do texto. Não foi utilizado como fonte de consulta para informações do texto
