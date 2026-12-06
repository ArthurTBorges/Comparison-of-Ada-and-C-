# Ada 95 — Strings, ponteiros, referências, variáveis e constantes

Este documento foi escrito com base em *Ada 95 Quality and Style: Guidelines for Professional Programmers*.

## 10. Strings

### 10.1. Tipo, índices e comprimento

`String` é o tipo predefinido de array unidimensional de `Character`, indexado pelo subtipo `Positive`. `Wide_String` usa `Wide_Character` e também é indexado por `Positive`. O tipo `String` permite diferentes limites de índice. Um objeto declarado como `String (1 .. 3)`, ou restringido pelo valor inicial como no exemplo abaixo, tem comprimento fixo durante sua existência. A concatenação com `&` constrói um novo valor de string (pp. 9–10, 14, 83–84, 87, 150, 196–197 e 235, §§ 2.1.1, 2.1.4, 5.5.2, 5.6.2, 7.2.1, 8.4.7 e 10.6.6, e p. 258, remissão à seção 3.6.3 do manual).

```ada
Nome        : String := "Ada";
Primeira    : constant Character := Nome (Nome'First);
Inicio      : constant String := Nome (1 .. 2);
Quantidade  : constant Natural := Nome'Length;
Identidade  : constant String := Nome & " 95";
```

### 10.2. Strings fixas, limitadas e sem limite declarado

| Categoria | Uso | Referência no livro |
| --- | --- | --- |
| Fixa | Objetos do tipo `String` com comprimento determinado. `Ada.Strings.Fixed` oferece operações como `Trim`, que pode remover espaços das extremidades de uma string. | pp. 196–197 e 235, §§ 8.4.7 e 10.6.5–10.6.6 |
| Limitada (*bounded*) | O comprimento pode variar até o máximo escolhido na instanciação de `Ada.Strings.Bounded.Generic_Bounded_Length`. | pp. 196–197 e 235, §§ 8.4.7 e 10.6.4–10.6.5 |
| Sem limite declarado (*unbounded*) | `Ada.Strings.Unbounded` oferece um tipo de comprimento variável sem máximo escolhido na declaração. A capacidade efetiva depende dos recursos disponíveis. O guia observa que a implementação pode usar memória dinâmica. | pp. 196–197 e 235, §§ 8.4.7 e 10.6.4–10.6.5 |

Um objeto `String (5 .. 7)` tem três caracteres, com índices 5, 6 e 7. O intervalo `Texto'Range` é adequado para percorrê-lo com um laço. Atribuições a strings de comprimento fixo exigem que o comprimento do valor seja compatível com o do objeto. O guia ilustra a importância das restrições ao manipular fatias de texto e os limites retornados pela leitura de linhas (pp. 83–84, 87 e 235–236, §§ 5.5.1–5.5.2, 5.6.2 e 10.6.6).

### 10.3. Limpeza e conversão de texto

O guia exemplifica o uso de `Ada.Strings.Fixed.Trim` em conjunto com `Ada.Characters.Handling.To_Upper`. A primeira operação, com `Side => Ada.Strings.Both`, retira espaços dos dois lados. A segunda converte o resultado para maiúsculas (pp. 196–197, § 8.4.7).

```ada
with Ada.Characters.Handling;
with Ada.Strings;
with Ada.Strings.Fixed;

procedure Normalizar is
   Original : constant String := "  Ada  ";
   Limpo    : constant String :=
     Ada.Characters.Handling.To_Upper
       (Ada.Strings.Fixed.Trim
          (Source => Original, Side => Ada.Strings.Both));
begin
   null;
end Normalizar;
```

Uma string de comprimento variável pode ser armazenada em `Unbounded_String`. No exemplo, `To_Unbounded_String` cria o valor inicial, `Append` acrescenta texto e `To_String` recupera um valor `String` para a saída. O guia situa os tipos de comprimento variável e suas operações na família `Ada.Strings` (pp. 196–197 e 235, §§ 8.4.7 e 10.6.4–10.6.5).

```ada
with Ada.Strings.Unbounded;
with Ada.Text_IO;

procedure Montar_Titulo is
   use Ada.Strings.Unbounded;
   Titulo : Unbounded_String := To_Unbounded_String ("Ada");
begin
   Append (Titulo, " 95");
   Ada.Text_IO.Put_Line (To_String (Titulo));
end Montar_Titulo;
```

## 11. Ponteiros e referências

### 11.1. Tipos de acesso a objetos

Um valor de um tipo `access` pode designar um objeto. `null` representa a ausência de objeto e é o valor inicial padrão dos objetos de acesso. `new` é um alocador. A forma `P.all` acessa o objeto designado e deve ser usada com uma referência válida. Copiar um valor de acesso cria outra referência ao mesmo objeto. Por isso, escrever por uma das referências pode alterar o valor observado pela outra (pp. 78–82 e 105–106, §§ 5.4.5–5.4.6 e 5.9.6).

```ada
-- Parte declarativa
type Inteiro_Ptr is access Integer;
P : Inteiro_Ptr := new Integer'(10);
Q : Inteiro_Ptr := P;

-- Parte executável
Q.all := 20;  -- P.all também vale 20.
```

### 11.2. Objetos declarados, alias e acesso constante

Um objeto declarado com `aliased` pode ser designado por um acesso compatível obtido com `'Access`. A forma `access all T` declara um tipo de acesso geral a variáveis de `T`. A forma `access constant T` permite consultar o objeto pela referência, sem alterá-lo por esse caminho. Isso possibilita o acesso indireto a objetos declarados diretamente, sem alocação explícita via `new`. As regras de acessibilidade limitam referências cujo tempo de vida poderia exceder o do objeto (pp. 80–82 e 104, §§ 5.4.6–5.4.7 e 5.9.3).

```ada
type Ref_Inteiro is access all Integer;
type Ref_Leitura is access constant Integer;

Contador : aliased Integer := 5;
Limite   : aliased constant Integer := 10;

Ref      : Ref_Inteiro := Contador'Access;
Leitura  : Ref_Leitura := Limite'Access;
```

O guia também mostra **acesso a subprogramas**, em que um valor designa um procedimento ou função de perfil compatível, por exemplo para selecionar uma operação em uma tabela. A igualdade entre valores de acesso produzidos por avaliações distintas de `'Access` sobre o mesmo subprograma pode depender da implementação (pp. 73–74 e 154, §§ 5.3.4 e 7.3.2).

### 11.3. Tempo de vida e passagem por referência

- **Desalocação.** A instância do procedimento genérico `Ada.Unchecked_Deallocation` libera o objeto indicado e coloca em `null` a variável de acesso passada à chamada. Outras referências ao mesmo objeto podem ficar pendentes. Perder a última referência a um objeto ainda alocado também impede desalocá-lo explicitamente por meio dela. Uma alocação pode gerar `Storage_Error` se faltar espaço (pp. 78–80, 103–104 e 160, §§ 5.4.5, 5.9.2–5.9.3 e 7.6.6).
- **Parâmetros.** Os modos `in`, `out` e `in out` expressam como o subprograma usa o parâmetro. O mecanismo de passagem é uma questão distinta. Certos compostos, como alguns registros sem etiqueta e arrays, podem ser passados por cópia ou por referência conforme a implementação. O guia recomenda evitar depender dessa escolha, especialmente quando o mesmo objeto pode ser alcançado por mais de um caminho (pp. 69–70 e 147–148, §§ 5.2.4 e 7.1.8).

### 11.4. Tipos incompletos e estruturas encadeadas

Uma declaração incompleta permite nomear um tipo antes de definir seus campos. Uma lista encadeada pode usar essa construção para declarar primeiro o tipo de acesso ao nó e, depois, definir o nó com um componente do tipo de acesso. `null` pode marcar o final da lista (pp. 78–80 e 258, § 5.4.5 e remissão à seção 3.10.1 do manual).

```ada
type No;
type Elo is access No;

type No is record
   Valor   : Integer;
   Proximo : Elo := null;
end record;

Inicio : Elo := new No'(Valor => 10, Proximo => null);
```

## 12. Variáveis e constantes

### 12.1. Declaração e atribuição

Uma **variável** é um objeto cujo valor pode mudar durante a execução. Na declaração, `:=` pode fornecer um valor inicial. Na parte executável, `:=` atribui um valor a uma variável. Uma **constante tipada**, declarada com `constant` seguido de um subtipo, é um objeto cujo valor permanece fixo após a elaboração. Restrições do subtipo, como a faixa de `Natural`, determinam quais valores podem ser atribuídos ao objeto (pp. 14–15, 30–31, 43 e 105–106, §§ 2.1.4, 3.2.6, 3.4.1 e 5.9.6).

```ada
-- Parte declarativa
Contagem       : Natural := 0;
Limite         : constant Natural := 100;
Rotulo         : constant String := "Itens";
Itens_Por_Caixa : constant := 12;

-- Parte executável
Contagem := Contagem + 1;
```

### 12.2. Constantes tipadas e números nomeados

`Itens_Por_Caixa` é um **número nomeado**, declarado por `Nome : constant := Expressao_Estatica;`. Essa forma se aplica a expressões numéricas estáticas. O resultado tem tipo universal inteiro ou real, conforme a expressão, e pode ser usado em contextos numéricos compatíveis. A constante `Limite` é um objeto do subtipo explícito `Natural`. O guia recomenda usar números nomeados para valores numéricos genuinamente universais e constantes tipadas quando o tipo ou a unidade faz parte do significado (pp. 30–31 e 172, §§ 3.2.6 e 8.2.1).

### 12.3. Inicialização e elaboração

 O guia recomenda dar valor aos objetos antes da primeira leitura, preferencialmente junto à declaração quando isso for possível. Uma variável escalar sem inicializador explícito pode partir sem um valor útil definido pelo programa. Componentes de registro podem ter seus próprios inicializadores na declaração do tipo e objetos de acesso têm `null` como valor inicial padrão. Se uma inicialização chama uma função, essa função precisa estar elaborada antes da chamada (pp. 79 e 105–106, §§ 5.4.5 e 5.9.6).

### 12.4. Exemplo de atualização com limite

O subtipo `Quantidade` reúne os valores aceitos de 0 a `Capacidade`. `Capacidade` é um número nomeado, enquanto `Passo` é uma constante tipada. O teste garante que o novo valor continue no intervalo antes da atribuição a `Total` (pp. 30–31, 43 e 105–106, §§ 3.2.6, 3.4.1 e 5.9.6).

```ada
procedure Contar is
   Capacidade : constant := 100;
   subtype Quantidade is Natural range 0 .. Capacidade;

   Passo : constant Quantidade := 1;
   Total : Quantidade := 0;
begin
   if Total <= Capacidade - Passo then
      Total := Total + Passo;
   end if;
end Contar;
```

## Referência bibliográfica

SOFTWARE PRODUCTIVITY CONSORTIUM. **Ada 95 Quality and Style**: guidelines for professional programmers. Version 01.00.10. Herndon, VA: Software Productivity Consortium, out. 1995. Documento SPC-94093-CMC, preparado para o Department of Defense Ada Joint Program Office. Dados bibliográficos conferidos na folha de rosto (folha 3 do PDF).

## Uso de I.A.

O ChatGpt foi utilizado para revisão ortográfica, de coesão e corência, e como agente de formatação do texto. Não foi utilizado como fonte de consulta para informações do texto
