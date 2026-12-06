# Ada 95 e C++11/14 — comparação dos tópicos 10 a 12

A comparação cobre **strings**, **Ponteiros e referências** e **Variáveis e constantes**. O guia *Ada 95 Quality and Style* e o livro *Effective Modern C++* foram utilizados como referência biblográfica e a análise individual de cada linguagem, sob a luz destes tópicos está em ADA/variaveis e C++/variaveis.

## 10. Strings

Em Ada 95, `String` é um array unidimensional de `Character` indexado por `Positive`. Seus objetos podem ter limites diferentes, mas o comprimento de cada objeto é fixado na criação. Em C++11/14, um literal comum é um array de `const char` terminado por nulo. Para manipular uma sequência cujo comprimento pode variar durante a execução, as escolhas mais próximas são `Ada.Strings.Unbounded.Unbounded_String` em Ada e `std::string` em C++. (Guia Ada, pp. 83–84, 87, 196–197, 235 e 258; Meyers, pp. 15–17 e 170–171; N4140, §§ 2.14.5 e 21.4.)

| Aspecto | Ada 95 | C++11/14 | Referências |
| --- | --- | --- | --- |
| Comprimento fixo | `Texto : String (5 .. 7) := "Ada";` cria um objeto de três caracteres. Uma atribuição ao objeto exige um valor de comprimento compatível. | `const char texto[] = "Ada";` cria um array de quatro elementos. O quarto é `'\0'`. | Guia Ada, pp. 83–84, 87 e 235–236; Meyers, pp. 15–17; N4140, §§ 2.14.5 e 8.5.2. |
| Comprimento variável | `Bounded_String` permite escolher um máximo na instanciação de `Ada.Strings.Bounded.Generic_Bounded_Length`. `Unbounded_String` permite crescimento sujeito aos recursos disponíveis. | `std::string` é `std::basic_string<char>`. O objeto armazena a sequência e pode mudar de comprimento durante o uso. | Guia Ada, pp. 196–197 e 235; Meyers, pp. 170–171 e 283–285; N4140, §§ 21.2 e 21.4. |
| Índice inicial | Depende dos limites do objeto. `Texto'First` vale 5 no exemplo e `Texto'Range` fornece o intervalo 5 a 7. | A sequência de `std::string` começa na posição 0. `texto.at(i)` verifica se a posição pertence à sequência e lança `std::out_of_range` quando está fora dela. | Guia Ada, pp. 83–84 e 87; Meyers, p. 28; N4140, § 21.4.5. |
| Comprimento e trecho | `Texto'Length` devolve a quantidade de elementos. Uma fatia como `Texto (5 .. 6)` usa limites inclusivos. | `texto.size()` e `texto.length()` devolvem a quantidade de elementos. `texto.substr(0, 2)` recebe posição inicial e quantidade. | Guia Ada, pp. 83–84 e 87; Meyers, p. 95; N4140, §§ 21.4.4 e 21.4.7.7. |
| Concatenação | `Texto & " 95"` produz um novo valor. Para acrescentar texto a um objeto `Unbounded_String`, pode-se usar `Append`. | `texto + " 14"` produz uma nova string. `texto += " 14"` acrescenta o sufixo ao objeto existente. | Guia Ada, pp. 196–197 e 235; Meyers, p. 284; N4140, §§ 21.4.6.1 e 21.4.8.1. |
| Texto largo e unidades de código | `Wide_String` contém elementos `Wide_Character` e também usa índices do subtipo `Positive`. | Em uma `std::string` que contém UTF-8, `size()` conta elementos `char`, que são as unidades de código da sequência. Uma letra acentuada pode ocupar mais de um elemento. | Guia Ada, pp. 150, 196–197 e 258; N4140, §§ 2.14.5 e 21.4.4. |

### 10.1. O mesmo texto com índices diferentes

Os dois programas exibem `Ad` e `Ada 95`. O programa Ada seleciona a fatia pelos índices 5 e 6 e concatena um novo valor. O programa C++ seleciona dois elementos a partir da posição 0 e acrescenta o sufixo ao objeto original. (Guia Ada, pp. 83–84, 87 e 235; N4140, §§ 21.4.6.1 e 21.4.7.7.)

```ada
with Ada.Text_IO;

procedure Mostrar_Texto is
   Texto : constant String (5 .. 7) := "Ada";
begin
   Ada.Text_IO.Put_Line (Texto (5 .. 6));
   Ada.Text_IO.Put_Line (Texto & " 95");
end Mostrar_Texto;
```

```cpp
#include <iostream>
#include <string>

int main() {
    std::string texto{"Ada"};
    std::cout << texto.substr(0, 2) << '\n';
    texto += " 95";
    std::cout << texto << '\n';
}
```

### 10.2. Bibliotecas, interoperabilidade e custo

- **Limpeza e conversão em Ada.** `Ada.Strings.Fixed.Trim` com `Side => Ada.Strings.Both` remove espaços nas duas extremidades. `Ada.Characters.Handling.To_Upper` converte o resultado para maiúsculas. Para representar texto que cresce, o material Ada usa `To_Unbounded_String`, `Append` e `To_String` para criar, acrescentar e obter um valor `String` para a saída. (Guia Ada, pp. 196–197 e 235.)
- **Compatibilidade com rotinas C.** Em C++, `texto.c_str()` devolve um ponteiro para uma sequência terminada em nulo. Sua validade depende da vida da string e de operações que possam invalidá-lo. `std::string dados("A\0B", 3);` conserva três elementos, enquanto `std::strlen(dados.c_str())` para no primeiro nulo e devolve 1. Em Ada, `'Length` é determinado pelos limites do array. (Guia Ada, pp. 83–84 e 87; N4140, §§ 21.4.2, 21.4.4, 21.4.7.1 e 21.7.)
- **Passagem e armazenamento.** Em C++, um parâmetro `const std::string&` evita copiar uma string existente, embora um literal possa exigir uma conversão para uma string temporária. Quando uma função precisa guardar a string, é possível receber por valor e mover o parâmetro para o membro. O custo depende da origem do argumento e da implementação. Com a *small string optimization* (SSO), mover uma string curta pode envolver copiar os caracteres guardados no próprio objeto. O guia Ada também observa que strings de comprimento variável podem usar memória dinâmica. (Guia Ada, pp. 196–197 e 235; Meyers, pp. 170–171, 205 e 281–290.)

## 11. Ponteiros e referências

Um valor de um tipo de acesso Ada e um ponteiro nativo C++ podem designar um objeto. Copiar esse valor pode criar dois caminhos para o mesmo objeto. A referência C++ tem uma regra diferente de vínculo. Depois de inicializada, uma atribuição através dela atinge o objeto vinculado. (Guia Ada, pp. 78–82; Meyers, pp. 11–15 e 58–60; N4140, §§ 8.3.1–8.3.2.)

| Operação ou propriedade | Ada 95 | C++11/14 | Referências |
| --- | --- | --- | --- |
| Designar objeto declarado | Declare o objeto `aliased` e obtenha `Objeto'Access` para um tipo compatível, como `access all Integer`. | Obtenha o endereço de um objeto comum com `&objeto` e armazene-o em um ponteiro compatível, como `int*`. | Guia Ada, pp. 80–82 e 104; Meyers, pp. 12–13; N4140, §§ 5.3.1 e 8.3.1. |
| Indireção | `P.all` acessa o objeto designado. | `*p` acessa o objeto apontado quando a indireção é válida. | Guia Ada, pp. 78–82; N4140, § 5.3.1. |
| Ausência de objeto | `null` é o valor inicial padrão de um objeto de acesso. | `nullptr` pode inicializar um ponteiro nulo. Um ponteiro local comum, como `int* p;`, fica com valor indeterminado quando declarado sem inicializador. | Guia Ada, pp. 78–79; Meyers, pp. 58–60; N4140, §§ 4.10 e 8.5. |
| Leitura pelo acesso | `access constant Integer` impede alterar o inteiro por aquele acesso. | `const int*` impede alterar o inteiro pelo ponteiro. O próprio ponteiro pode receber outro endereço. | Guia Ada, pp. 80–82; Meyers, pp. 12–15; N4140, § 8.3.1. |
| Acesso fixo | Uma constante de um tipo de acesso conserva o valor de acesso. Quando o tipo designa uma variável, ainda se pode alterar o objeto designado. | `int* const` fixa o endereço e permite alterar o inteiro. `const int* const` fixa o endereço e oferece acesso de leitura. | Guia Ada, pp. 30–31 e 78–82; Meyers, pp. 12–15; N4140, § 8.3.1. |
| Tempo de vida | Regras de acessibilidade limitam referências a objetos que poderiam morrer antes de quem os designa. A desalocação explícita ainda pode deixar aliases pendentes. | Ponteiros e referências podem ficar pendentes quando termina a vida do objeto. Um caso é devolver uma referência a uma variável local. | Guia Ada, pp. 78–82 e 103–104; Meyers, p. 29; N4140, § 3.8. |
| Acesso a operações | Um tipo de acesso a subprograma pode designar procedimentos ou funções de perfil compatível, por exemplo em uma tabela de operações. | Um ponteiro de função pode designar uma função de tipo compatível e ser usado para chamá-la. | Guia Ada, pp. 73–74 e 154; Meyers, pp. 17–18; N4140, §§ 8.3.1 e 8.3.5. |

### 11.1. Dois nomes para o mesmo objeto

Os dois exemplos exibem 20. Em Ada, `Q` recebe uma cópia do valor de acesso de `P`. Em C++, `ref` é uma referência lvalue ao mesmo inteiro que `p` aponta. (Guia Ada, pp. 78–82; Meyers, pp. 11–13; N4140, §§ 8.3.1–8.3.2.)

```ada
with Ada.Text_IO;

procedure Mostrar_Acesso is
   type Ref_Inteiro is access all Integer;
   Valor : aliased Integer := 10;
   P     : Ref_Inteiro := Valor'Access;
   Q     : Ref_Inteiro := P;
begin
   Q.all := 20;
   Ada.Text_IO.Put_Line (Integer'Image (P.all));
end Mostrar_Acesso;
```

```cpp
#include <iostream>

int main() {
    int valor{10};
    int* p = &valor;
    int& ref = valor;
    ref = 20;
    std::cout << *p << '\n';
}
```

### 11.2. Referências C++ e parâmetros Ada

| Recurso | Efeito | Referências |
| --- | --- | --- |
| C++ `T&` | Referência lvalue. `int& r = x;` vincula `r` a `x`. Uma atribuição posterior a `r` modifica `x`. | Meyers, pp. 11–12; N4140, §§ 8.3.2 e 8.5.3. |
| C++ `const T&` | Oferece acesso de leitura. Em uma declaração local como `const std::string& s = std::string("Ada");`, o temporário tem sua vida estendida até o fim da vida de `s`. | Meyers, pp. 170–171; N4140, §§ 8.5.3 e 12.2. |
| C++ `T&&` com tipo fixo | Referência rvalue. O nome de uma variável declarada assim é uma expressão lvalue. `std::move` permite selecionar uma operação de movimento, quando disponível. | Meyers, pp. 158–164. |
| C++ `T&&` com dedução | Em `template<class T> void f(T&& x)`, o parâmetro pode receber lvalues e rvalues. Pelo colapso de referências, a combinação resulta em `&` se uma das partes for `&`, ou em `&&` se ambas forem `&&`. Nesse padrão, `std::forward<T>(x)` preserva a categoria recebida. | Meyers, pp. 161–168 e 197–203. |
| Ada `in`, `out`, `in out` | Os modos indicam como o subprograma usa o parâmetro. Para certos arrays e registros sem etiqueta, o mecanismo pode ser cópia ou referência, conforme a implementação. O guia recomenda evitar depender dessa escolha quando há caminhos distintos para alcançar o mesmo objeto. | Guia Ada, pp. 69–70 e 147–148. |

### 11.3. Alocação, desalocação e posse

Em Ada 95, `new` cria um objeto designado por um valor de acesso e pode levantar `Storage_Error` quando falta espaço. Uma instância de `Ada.Unchecked_Deallocation` libera o objeto e coloca em `null` a variável de acesso usada na chamada. Outras variáveis que apontavam para o objeto podem ficar pendentes. Em uma estrutura encadeada, uma declaração incompleta como `type No;` permite definir `type Elo is access No;` antes de completar o registro, cujo campo `Proximo` pode armazenar `null` para marcar o fim. (Guia Ada, pp. 78–80, 103–104, 160 e 258.)

Em C++11/14, um ponteiro nativo expressa o endereço. A biblioteca oferece tipos que codificam como a responsabilidade pela vida do recurso é distribuída. (Meyers, pp. 118–120, 125–130 e 134–136.)

| Tipo C++ | Responsabilidade | Referências |
| --- | --- | --- |
| `std::unique_ptr<T>` | Posse exclusiva, transferível por movimento. O deleter é executado quando o ponteiro libera o recurso que possui. | Meyers, pp. 118–120. |
| `std::shared_ptr<T>` | Posse compartilhada. O último proprietário libera o recurso conforme o deleter. Criar dois controles independentes a partir do mesmo ponteiro bruto pode provocar dupla destruição. | Meyers, pp. 125–126 e 128–130. |
| `std::weak_ptr<T>` | Observa um recurso gerenciado por `shared_ptr`. `lock()` produz um `shared_ptr` que compartilha a posse, se o recurso estiver vivo, ou um ponteiro inteligente vazio. | Meyers, pp. 134–136. |

`std::make_shared` está disponível desde C++11 e `std::make_unique` desde C++14. Ambas criam o objeto junto com o ponteiro inteligente correspondente. Um deleter personalizado é um exemplo de requisito que pode levar à construção direta do ponteiro inteligente. (Meyers, pp. 139–144.)

## 12. Variáveis e constantes

| Aspecto | Ada 95 | C++11/14 | Referências |
| --- | --- | --- | --- |
| Declaração e atualização | `Total : Natural := 0;` declara e inicializa. Em uma instrução posterior, `Total := Total + 1;` altera a variável. | `int total{0};` e `int total = 0;` são formas de inicialização. Em uma instrução posterior, `total = total + 1;` altera a variável. | Guia Ada, pp. 14–15 e 43; Meyers, pp. 49–52; N4140, §§ 8.5 e 8.5.4. |
| Inicialização e subtipo | Uma variável escalar pode começar sem valor útil definido pelo programa se for declarada sem inicializador explícito. Componentes de registros podem ter inicializadores próprios. O subtipo restringe valores admitidos nas atribuições. | Um `int` local comum sem inicializador tem valor indeterminado. A inicialização com chaves rejeita conversões de estreitamento, como `int x{2.5};`. | Guia Ada, pp. 43 e 105–106; Meyers, pp. 49–52; N4140, §§ 8.5 e 8.5.4. |
| Constante tipada ou qualificada | `Limite : constant Natural := 100;` declara um objeto constante de subtipo explícito. O valor inicial pode ser calculado na elaboração, desde que o subprograma chamado já esteja elaborado. | `const int limite = ler_limite();` declara um objeto constante que pode ter inicializador avaliado em execução. Um inteiro `const` inicializado com expressão constante pode servir em contextos que exigem uma constante integral. | Guia Ada, pp. 30–31 e 105–106; Meyers, pp. 97–99; N4140, §§ 5.19 e 7.1.6.1. |
| Valor estático | `Capacidade : constant := 100;` declara um número nomeado. Sua expressão é numérica e estática, de tipo universal inteiro ou real conforme o caso. | `constexpr int capacidade = 100;` declara uma variável constante de tipo explícito e exige inicialização adequada para avaliação constante. Pode definir a extensão de `std::array<int, capacidade>`. | Guia Ada, pp. 30–31 e 172; Meyers, pp. 97–99; N4140, §§ 5.19 e 7.1.5. |
| Tipo e dedução | Um objeto comum tem subtipo indicado na declaração. Um número nomeado pode ser usado em contextos numéricos compatíveis com o seu tipo universal. | `auto total = 0;` deduz `int`. Uma cópia por valor com `auto` descarta o `const` de nível superior. `const auto&` declara uma referência de leitura. | Guia Ada, pp. 30–31 e 172; Meyers, pp. 14–15, 19–20 e 37–38; N4140, § 7.1.6.4. |

Um literal, como `42`, escreve um valor diretamente no código. Um número nomeado Ada e uma variável `constexpr` C++ dão um nome a um valor utilizável em contextos estáticos, com regras distintas de tipo. C++ também permite funções `constexpr` que podem ser avaliadas como expressões constantes ou executadas com entradas obtidas em tempo de execução. C++14 permite corpos de função `constexpr` mais flexíveis que C++11. (Guia Ada, pp. 30–31 e 172; Meyers, pp. 97–102; N4140, §§ 2.14, 5.19 e 7.1.5.)

### 12.1. Escopo, elaboração e duração

Em Ada, as declarações são elaboradas antes de executar as instruções do corpo correspondente. Uma inicialização que depende de uma função exige que ela já esteja elaborada. O guia recomenda estabelecer o valor do objeto antes da primeira leitura. (Guia Ada, pp. 105–106.)

Em C++, escopo trata da visibilidade de um nome e duração do armazenamento trata de por quanto tempo o armazenamento existe. Em uma função, tanto `int total{0};` como `static int chamadas{0};` têm nome local. O primeiro tem armazenamento automático e o segundo conserva o estado entre chamadas. `thread_local` fornece uma instância por thread. Um objeto criado por `new` tem duração dinâmica e pode ter uma vida diferente da variável que guarda seu endereço. (Meyers, pp. 118–120, 125–126, 134–136 e 223–224; N4140, §§ 3.3, 3.7 e 6.7.)

### 12.2. Contador com limite

Os dois programas exibem 1. Em Ada, `Quantidade` impõe o intervalo de 0 a `Capacidade` e o teste evita excedê-lo antes de atribuir. Em C++, `constexpr` dá nome ao limite conhecido estaticamente e a lógica da atualização mantém o contador dentro da faixa desejada. A variável `total` tem a faixa do tipo `int`. (Guia Ada, pp. 30–31, 43 e 105–106; Meyers, pp. 49–52 e 97–99; N4140, §§ 5.19 e 7.1.5.)

```ada
with Ada.Text_IO;

procedure Contar is
   Capacidade : constant := 100;
   subtype Quantidade is Natural range 0 .. Capacidade;
   Passo : constant Quantidade := 1;
   Total : Quantidade := 0;
begin
   if Total <= Capacidade - Passo then
      Total := Total + Passo;
   end if;
   Ada.Text_IO.Put_Line (Integer'Image (Total));
end Contar;
```

```cpp
#include <iostream>

int main() {
    constexpr int capacidade{100};
    const int passo{1};
    int total{0};

    if (total <= capacidade - passo) {
        total += passo;
    }

    std::cout << total << '\n';
}
```

## Síntese

| Tópico | Distinção prática |
| --- | --- |
| Strings | Ao converter `String` para uma representação C++, considere os limites de índice, se o comprimento precisa variar e se a interface usa terminador nulo. |
| Ponteiros e referências | Ao escolher entre acesso Ada, ponteiro, referência ou ponteiro inteligente C++, identifique se o vínculo pode mudar e quem controla a vida do objeto. |
| Variáveis e constantes | Diferencie a restrição de faixa de um subtipo, a imutabilidade de um objeto e a possibilidade de usar seu valor em uma expressão estática. |

## Referências bibliográficas

- SOFTWARE PRODUCTIVITY CONSORTIUM. *Ada 95 Quality and Style: guidelines for professional programmers*. Version 01.00.10. Herndon, VA: Software Productivity Consortium, out. 1995. Documento SPC-94093-CMC, preparado para o Department of Defense Ada Joint Program Office.
- MEYERS, Scott. *Effective Modern C++: 42 specific ways to improve your use of C++11 and C++14*. 1. ed. Sebastopol: O’Reilly Media, 2015. ISBN 978-1-491-90399-5.
- ISO/IEC JTC 1/SC 22/WG 21. *Working Draft, Standard for Programming Language C++*. Documento N4140, 2014. [Índice por seção](https://timsong-cpp.github.io/cppwp/n4140/).