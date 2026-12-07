# Comparison-of-Ada-and-C-
A comparative study of Ada and C++, exploring their syntax, programming paradigms, memory management, type systems, performance, and safety features. The repository highlights the main similarities and differences between the two languages through practical code examples and analysis.

## Motivação

A escolha do par **Ada** (linguagem histórica) e **C++** (linguagem contemporânea) ocorreu principalmente pelo fato de ambas terem surgido no início da década de 1980 com o propósito de atender ao desenvolvimento de sistemas complexos e de alto desempenho, mas seguindo ideias de projeto opostas que moldaram suas trajetórias até os dias atuais.

* **Enquadramento Histórico e Contemporâneo:** Projetada para o Departamento de Defesa dos Estados Unidos (Ada 83), a linguagem **Ada** consolidou-se como uma tecnologia usada em sistemas legados (aviação, defesa, sistemas ferroviários e aeroespaciais). Em contrapartida, o **C++**  originalmente feito como uma extensão orientada a objetos da linguagem C passou por contínuas mudanças, mantendo-se como uma das linguagens contemporâneas mais relevantes e ativamente utilizadas na indústria de software (motores de jogos, sistemas operacionais, navegadores e infraestrutura de alta performance).
* **Contraste nas Decisões de Projeto e *Trade-offs*:** A comparação entre as duas linguagens permite investigar diretamente o conflito entre **segurança estrita/confiabilidade** e **flexibilidade/controle de baixo nível**:
  * **Ada** prioriza a legibilidade, a prevenção de erros em tempo de compilação e execução, um sistema de tipos extremamente rígido e suporte nativo à concorrência em favor da previsibilidade.
  * **C++** prioriza o princípio de *zero-overhead* ("não pague pelo que não usa"), a compatibilidade retroativa com C e o controle direto sobre a memória e o *hardware*, transferindo maior responsabilidade ao programador e oferecendo abstrações poderosas em troca de maior complexidade da linguagem.

Dessa forma, o estudo comparativo entre Ada e C++ evidencia como diferentes prioridades de engenharia influenciam mecanismos centrais, como sistema de tipos, gerenciamento de memória, modularização, programação genérica e tratamento de exceções.

## Estrutura do projeto

- `ADA/`: exemplos organizados por tema (`escopo/`, `tipos/`, `memoria/`, `expressoes/`, `modularizacao/`, `compilacao_separada/`, `polimorfismo/`, `programacao_generica/`, `sobrecarga/`, `tratamento_excecao/`).
- `C++/`: exemplos equivalentes organizados pelos mesmos temas.
- `comparacoes/experimentos/`: registro dos experimentos práticos, comandos e resultados observados.
- `docs/referencias.md`: referências utilizadas no projeto.
- `LICENSE`: licença do projeto, ainda a definir.

# Como Executar o Projeto

Guia rápido para configurar o ambiente Docker, compilar e executar os códigos em **Ada 2012** e **C++17**.

## 1. Construir a imagem Docker

Execute o comando abaixo na raiz do repositório **apenas na primeira vez**.

```bash
docker build -t lp-ada-cpp .
```

## 2. Acessar o terminal do container

Sempre que for programar ou testar códigos, inicie o container a partir da **raiz do repositório** usando o comando correspondente ao seu sistema:

* **Linux / WSL / macOS:**
  ```bash
  docker run --rm -it -v "$(pwd):/workspace" lp-ada-cpp
  ```

* **Windows (PowerShell):**
  ```powershell
  docker run --rm -it -v "${PWD}:/workspace" lp-ada-cpp
  ```

> **Nota:** A pasta do projeto é vinculada a `/workspace` dentro do container. Todas as alterações feitas nos arquivos permanecem salvas no seu computador mesmo após encerrar a sessão com `exit`.

## 3. Compilar e executar os códigos

Já dentro do terminal do container, acesse a pasta desejada e execute os comandos de compilação para **Ada 2012** (`-gnat2012`) e **C++17** (`-std=c++17`):

### Ada 2012
Para exemplos de arquivo único ou pacotes com unidades dependentes (o `gnatmake` resolve automaticamente `.ads`, `.adb` e subunidades `separate`):
```bash
cd /workspace/ADA/<subpasta>
gnatmake -gnat2012 <arquivo_principal>.adb && ./<arquivo_principal>
```

### C++17
Para exemplos de arquivo único (`escopo`, `polimorfismo`, `programacao_generica`, `sobrecarga`, `tratamento_excecao`):
```bash
cd /workspace/C++/<subpasta>
g++ -std=c++17 -Wall -Wextra <arquivo>.cpp -o <arquivo> && ./<arquivo>
```
## Uso de Inteligência Artificial

Para facilitar o desenvolvimento deste trabalho e superar a falta de familiaridade dos integrantes com as linguagens de programação utilizadas, foram utilizadas as plataformas **Gemini**, **GPT** e **Claude**. Essas ferramentas foram usadas para a procura referências técnicas a serem consultadas além do esclarecimento de dúvidas na construção e revisão dos códigos.

## Conclusão

A análise comparativa entre **Ada** e **C++** mostra que as diferenças entre ambas não representam uma simples evolução de "antiga para moderna", mas as prioridades distintas de projeto diante de restrições histórica, enquanto Ada foca em maximizar confiabilidade, legibilidade e verificabilidade em sistemas de longa duração, C++ priorizou eficiência máxima, flexibilidade e controle direto sobre o hardware com abstrações de custo zero.

### 1. Decisões de projeto de Ada que permanecem relevantes atualmente

Mesmo décadas após sua originem, diversas escolhas arquiteturais de Ada continuam atuais e vêm sendo reultilizadas por linguagens modernas voltadas à segurança e confiabilidade:

* **Sistema de tipos forte com subtipos e restrições de faixa :** Ao impedir conversões implícitas entre tipos numericamente compatíveis, e permitir restringir o domínio válido de valores diretamente na definição do tipo, Ada transfere para o compilador e para verificações em tempo de execução a detecção precoce de falhas de lógica e overflow. Esse mecanismo reduz drasticamente erros silenciosos sem exigir código defensivo repetitivo.
* **Modos de passagem de parâmetros (`in`, `out`, `in out`):** Ada separa a intenção contratual da interface (leitura, escrita ou atualização) do mecanismo de implementação (cópia ou referência). Melhorando a legibilidade das assinaturas de subprogramas, previnindo efeitos colaterais acidentais em parâmetros somente de leitura e dá liberdade ao compilador para otimizar a passagem de estruturas maiores sem expor ponteiros ao programador.
* **Separação nativa entre especificação (`.ads`) e corpo (`.adb`):** O modelo de pacotes de Ada impõe encapsulamento e compilação separada consistente desde a origem da linguagem, evitando o acoplamento textual provocado pelo pré-processador e facilitando a manutenção em equipes grandes.
* **Legibilidade priorizada sobre concisão:** A sintaxe explícita e pouco ambígua de Ada diminui a redigibilidade em troca de alta confiabilidade, característica valiosa em sistemas em que o custo de manutenção e certificação supera em muito o custo da escrita.

### 2. Problemas e limitações tratados de forma diferente pelo C++ contemporâneo

O C++ contemporâneo aborda limitações de ergonomia, expressividade e gerenciamento dinâmico de recursos por meio de mecanismos distintos:

* **Gerenciamento determinístico de recursos via RAII e ponteiros inteligentes:** Enquanto Ada tradicionalmente desencoraja o uso livre de ponteiros e favorece alocação estática ou na pilha para preservar previsibilidade, o C++ moderno resolve o ciclo de vida dinâmico de memória e outros recursos  atrelando-os ao escopo de objetos e utilizando ponteiros com propriedade explícita, mantendo desempenho previsível sem depender de garbage collection.
* **Programação genérica expressiva com abstrações de custo zero:** Em contraste com os pacotes genéricos de Ada, que exigem instanciação explícita e possuem menor flexibilidade estrutural, C++ combina templates, dedução automática de tipos, avaliação em tempo de compilação e restrições semânticas. Isso permite escrever bibliotecas altamente reutilizáveis cuja especialização ocorre em tempo de compilação, sem penalidade em tempo de execução.
* **Expressividade multiparadigma e concisão:** O suporte integrado a funções anônimas com captura controlada, semântica de movimentação e sobrecarga de operadores reduz o código em comparação com Ada, embora transfira ao programador maior responsabilidade para evitar comportamentos indefinidos e armadilhas de aliasing ou tempo de vida de referências.

### 3. Características a preservar em uma nova linguagem para domínio semelhante

Caso uma nova linguagem fosse projetada hoje para sistemas críticos, embarcados e de alto desempenho, a abordagem mais equilibrada combinaria a segurança por construção de Ada com o determinismo de recursos e a eficiência de C++:

* **De Ada, preservaríamos:** a tipagem forte sem conversões numéricas implícitas perigosas; o suporte nativo a tipos com restrições de faixa e invariantes verificáveis; os modos semânticos de parâmetros (`in`, `out`, `in out`) para explicitar contratos de mutabilidade; e um sistema de módulos com separação limpa entre interface e implementação, sem uso de de inclusão textual de cabeçalhos.
* **De C++, preservaríamos:** o modelo de RAII e semântica de movimentação para gerenciamento determinístico de memória e recursos sem garbage collector, a filosofia de abstrações de custo zero baseada em polimorfismo estático com restrições explícitas e computação em tempo de compilação, além da capacidade de controlar diretamente a representação e o alinhamento dos dados em memória quando exigido pelo hardware.

**Justificativa:** Essa combinação atacaria diretamente os principais trade-offs observados nas duas linguagens. Ao adotar as garantias estáticas e contratuais de Ada como padrão seguro, elimina-se grande parte da superfície de erros de memória e de conversão implícita historicamente associada ao C++; ao incorporar o RAII e o polimorfismo estático de C++, preserva-se o controle fino sobre desempenho, uso de recursos sem a rigidez e a verbosidade excessiva que limitaram a adoção de Ada em algumas areas.