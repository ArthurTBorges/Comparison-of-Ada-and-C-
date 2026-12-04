# Implementação: Ada 95 e C++20

Uma linguagem de programação não deve ser confundida com o compilador usado para executá-la. Ada 95 e C++20 são padrões que definem regras de sintaxe e semântica. GNAT e G++ são implementações desses padrões. Outros compiladores também podem implementar as mesmas linguagens.

## Ada 95

Neste trabalho, os programas Ada serão compilados com GNAT. GNAT faz parte da família GCC e oferece suporte a diferentes versões de Ada. A opção `-gnat95` informa que o código deve obedecer às regras de Ada 95.

O comando adotado pelo grupo é:

```bash
gnatmake -gnat95 arquivo.adb
```

`gnatmake` coordena as ferramentas necessárias para construir o programa. Primeiro, as unidades Ada são analisadas e compiladas. Depois, o binder verifica dependências de elaboração e determina uma ordem válida para inicializar as unidades. Por fim, o linker reúne os arquivos objeto e as bibliotecas para gerar o executável.

Essa etapa de binding é importante em Ada porque um programa pode possuir várias unidades de biblioteca com relações de dependência. A verificação ajuda a detectar problemas na ordem de elaboração e gera o código necessário para inicializar e finalizar o programa.

No ambiente utilizado pelo grupo, GNAT produz código nativo para a plataforma do contêiner. Não está sendo utilizada uma máquina virtual, bytecode ou compilação JIT. Isso descreve a implementação escolhida no trabalho, e não uma obrigação para toda implementação possível de Ada.

## C++20

Os programas C++ serão compilados com G++, que também pertence à família GCC. A opção `-std=c++20` seleciona o dialeto correspondente ao padrão C++20. As opções `-Wall` e `-Wextra` solicitam diagnósticos adicionais, mas não alteram a definição da linguagem.

O comando adotado pelo grupo é:

```bash
g++ -std=c++20 -Wall -Wextra arquivo.cpp -o arquivo
```

De forma simplificada, a construção de um programa C++ começa pelo processamento de diretivas como `#include`. Cada arquivo fonte forma uma unidade de tradução após o pré-processamento. O compilador analisa essa unidade, instancia os templates necessários e gera código objeto. O linker combina os objetos e as bibliotecas para produzir o executável.

C++20 também define módulos, que oferecem uma alternativa ao modelo tradicional baseado em inclusões textuais. Entretanto, o suporte a módulos depende da versão e das opções do compilador. Por isso, o trabalho deve descrever apenas os recursos realmente usados e testados.

No ambiente escolhido, G++ também gera código nativo. Não há bytecode, máquina virtual ou JIT no processo documentado pelo grupo.

## Comparação

As duas implementações usadas pertencem à família GCC e geram executáveis nativos. Isso permite comparar as linguagens em um ambiente semelhante, mas não torna GNAT e G++ a mesma ferramenta. Cada compilador possui etapas e responsabilidades relacionadas à estrutura de sua linguagem.

GNAT trabalha com unidades Ada e inclui uma etapa de binding. Isso favorece a verificação das dependências de elaboração, mas acrescenta um conceito ao processo de construção. G++ trabalha tradicionalmente com unidades de tradução e inclusões textuais. Esse modelo possui amplo suporte e permite compilação separada, mas pode repetir o processamento de cabeçalhos e aumentar a complexidade da construção.

O código nativo favorece desempenho e acesso direto à plataforma nas duas linguagens. Em contrapartida, o executável gerado depende da arquitetura e da interface binária do destino. Para executar em outra plataforma, normalmente é necessário recompilar o programa.

## Registro do ambiente

Os testes desta parte foram executados com GNAT 12.2.0 e G++ 12.2.0. Os seguintes comandos foram usados para consultar as versões dentro do contêiner:

```bash
gnatmake --version
gnatls -v
g++ --version
```

O `Dockerfile` instala os pacotes disponíveis no repositório da imagem Debian sem fixar seus números de versão. Assim, reconstruções realizadas em momentos diferentes podem instalar revisões diferentes. Os resultados desta execução estão registrados em `comparacoes/experimentos/resultados-escopo-identificadores.md`.

## Fontes

- AdaCore. [GNAT User's Guide](https://docs.adacore.com/gnat_ugn-docs/html/gnat_ugn/gnat_ugn/building_executable_programs_with_gnat.html).
- Ada 95 Reference Manual, seção 10, sobre estrutura e compilação de programas.
- GNU Project. [C++ Dialect Options](https://gcc.gnu.org/onlinedocs/gcc/C_002b_002b-Dialect-Options.html).
- GNU Project. [C++20 Support in GCC](https://gcc.gnu.org/projects/cxx-status.html).
- ISO C++ Committee. [C++20 working draft N4861](https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2020/n4861.pdf).
