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

Execute o comando abaixo na raiz do repositório **apenas na primeira vez** (ou sempre que modificar o `Dockerfile`):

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
