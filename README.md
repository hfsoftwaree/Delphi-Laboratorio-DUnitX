# Delphi-Laboratorio-DUnitX

Repositório dedicado ao aprendizado e à prática de **testes automatizados com DUnitX**, utilizando Delphi e Object Pascal.

O objetivo é disponibilizar exercícios práticos que permitam desenvolver, testar e validar códigos em diferentes situações, compreendendo como os testes unitários funcionam e como podem ser aplicados durante o desenvolvimento de software.

O projeto começa com exercícios simples, voltados à compreensão da linguagem e da estrutura dos testes. Com o tempo, serão adicionados novos exercícios envolvendo diferentes recursos do Delphi, operações, funções, procedures, regras de negócio e outros cenários que possam ser implementados e validados com DUnitX.

## Objetivos do projeto

- Aprender a criar e executar testes automatizados com DUnitX.
- Praticar a validação de funções, procedures e métodos.
- Compreender o funcionamento das asserções (`Assert`) e dos resultados esperados.
- Identificar erros e comportamentos inesperados por meio de testes.
- Aprender a testar diferentes situações, incluindo entradas válidas, inválidas e casos extremos.
- Desenvolver o hábito de validar o código durante o processo de desenvolvimento.
- Explorar diferentes recursos do Delphi aplicando testes unitários.

## Como o projeto está organizado

Os exercícios são separados por categorias e organizados individualmente, permitindo estudar e praticar cada assunto de forma independente.

Cada exercício pode conter:

- **README.md:** explicações, orientações e desafios propostos.
- **Source:** implementação do código que será testado.
- **Tests:** projeto Delphi com os testes automatizados utilizando DUnitX e, quando aplicável, uma interface gráfica VCL.
- **img:** imagens utilizadas na documentação.

## Proposta de aprendizado

A ideia não é apenas apresentar códigos prontos, mas permitir que o estudante compreenda o que está sendo implementado e, principalmente, aprenda a validar seu funcionamento.

Os exercícios podem ser utilizados como ponto de partida para modificações e novos experimentos. O estudante também pode criar suas próprias implementações e desenvolver testes para verificar se os resultados correspondem ao comportamento esperado.

**O foco principal é praticar testes unitários com DUnitX e entender como essa ferramenta pode ser utilizada para aumentar a confiabilidade do código desenvolvido em Delphi.**

---

## Requisitos

| Item | Versão / Observação |
|---|---|
| Delphi | 12 (versão utilizada e testada). Versões anteriores podem funcionar, mas não foram validadas. |
| DUnitX | Disponível no ambiente Delphi ou obtido pelo [repositório oficial](https://github.com/VSoftTechnologies/DUnitX) |
| Sistema operacional | Windows |

Não é necessário ter experiência prévia com DUnitX para começar. Os exercícios possuem orientações sobre onde escrever o código, como executar os testes e como visualizar os resultados.

---

## Configuração do ambiente

### 1. Clonar o repositório

```bash
git clone https://github.com/hfsoftwaree/Delphi-Laboratorio-DUnitX.git
```

### 2. Obter e configurar o DUnitX

O DUnitX precisa estar disponível para o compilador Delphi. O Delphi 12 pode já incluir o framework, mas, se o compilador não encontrar as Units do DUnitX (erro como `File not found: 'DUnitX.TestFramework.dcu'`), siga os passos abaixo.

#### 2.1. Baixar o DUnitX

Baixe ou clone o código-fonte em:

https://github.com/VSoftTechnologies/DUnitX

Extraia (ou clone) em uma pasta de sua preferência, por exemplo:

```text
C:\Bibliotecas\DUnitX
```

> **Dica:** evite pastas com restrição de escrita, como `C:\Program Files (x86)`, pois podem exigir permissão de administrador.

#### 2.2. Criar a variável de ambiente do IDE

1. Acesse **Tools > Options > IDE > Environment Variables**.
2. Na seção **User System Overrides**, verifique se já existe uma variável chamada `DUNITX`.
3. Se não existir, clique em **New** e preencha:
   - **Variable name:** `DUNITX`
   - **Variable value:** caminho da pasta raiz do DUnitX, por exemplo `C:\Bibliotecas\DUnitX`
4. Clique em **OK**.

#### 2.3. Adicionar a pasta Source ao Library Path

1. Acesse **Tools > Options > Language > Delphi > Library**.
2. Em **Selected Platform**, escolha **Windows 32-bit** (e repita o processo para **Windows 64-bit**, se for compilar nessa plataforma).
3. No campo **Library path**, clique nos **três pontinhos (...)**.
4. Na janela que abrir, clique no botão com ícone de **pasta** e selecione a pasta `Source` dentro do diretório raiz do DUnitX, por exemplo:

   ```text
   C:\Bibliotecas\DUnitX\Source
   ```

   Alternativamente, você pode digitar o caminho usando a variável criada: `$(DUNITX)\Source`

5. Clique em **Add** (ou **OK**), confirme e salve.

> **Importante:** reinicie o Delphi após alterar as variáveis de ambiente, para garantir que sejam carregadas.

### 3. Abrir um exercício

Cada exercício possui sua própria estrutura e projeto independente.

Exemplo:

`01_Fundamentos/01_HelloWorld/Tests/HelloWorld_Tests.dproj`

Abra o arquivo `.dproj` no Delphi 12.

> **Dica:** para visualizar o código principal do projeto, utilize `Project > View Source`.

### 4. Compilar e executar

Use **Project > Build** (e não apenas Run), para garantir que todas as units foram recompiladas.

---

## Como utilizar os exercícios

Cada exercício possui arquivos com responsabilidades diferentes.

| Arquivo | Finalidade |
|---|---|
| `uHelloWorld.pas` | Onde você cria e implementa as funções e procedures. |
| `TestHelloWorld.pas` | Onde são feitas as chamadas e validações utilizando DUnitX. |
| `uPrincipal.pas` | Interface gráfica VCL para experimentar chamadas utilizando componentes visuais. |
| `HelloWorld_Tests.dpr` | Arquivo principal, responsável pela inicialização e controle de execução do projeto. |

**Importante:** cada arquivo possui orientações em seus comentários, indicando onde você deve trabalhar e qual é sua finalidade.

### Menu de execução

Ao executar o projeto, será apresentado um menu no console:

```text
========================================
          HELLOWORLD - DELPHI 12
========================================

1 - Executar testes DUnitX (Console)
2 - Abrir interface grafica (VCL)
0 - Sair
```

| Opção | Função |
|---|---|
| **1** | Executa os testes automatizados utilizando DUnitX. |
| **2** | Abre a interface gráfica VCL para experimentar as funções e procedures. |
| **0** | Encerra o programa. |

**Atenção:** a interface VCL serve para praticar chamadas e visualizar resultados. Ela não substitui os testes automatizados. A validação automática é realizada pelo DUnitX.

---

## Entendendo os resultados do DUnitX

Quando todos os testes passam, o resultado será semelhante a:

```text
Tests Found   : 7
Tests Ignored : 0
Tests Passed  : 7
Tests Leaked  : 0
Tests Failed  : 0
Tests Errored : 0
```

Quando um teste falha, o DUnitX informa qual teste apresentou o problema e compara o resultado esperado com o obtido.

Exemplo:

```text
Failing Tests

  TestHelloWorld.TTestHelloWorld.TestGetHelloWorld2
  Message: Expected [Hello, World!] but got [Hello, World]
```

Isso facilita a identificação de erros durante o desenvolvimento.

---

## Estrutura do repositório

Os exercícios são organizados por categorias numeradas, seguindo uma sequência de aprendizado.

```text
Delphi-Laboratorio-DUnitX/
├── README.md
├── LICENSE
├── .gitignore
│
└── 01_Fundamentos/
    ├── README.md
    │
    └── 01_HelloWorld/
        ├── README.md
        ├── Source/
        │   └── uHelloWorld.pas
        ├── Tests/
        │   ├── HelloWorld_Tests.dpr
        │   ├── HelloWorld_Tests.dproj
        │   ├── HelloWorld_Tests.res
        │   ├── TestHelloWorld.pas
        │   ├── uPrincipal.pas
        │   └── uPrincipal.dfm
        └── img/
        │   └── ConsoleResultError.PNG
        │   └── ConsoleResultOk.PNG
        │   └── ConsoleResultVCL.PNG
```

Cada exercício possui seu próprio README, explicando os conceitos, a estrutura, a execução e os desafios propostos.

A separação entre `Source` e `Tests` permite manter a implementação independente da interface gráfica e dos testes.

---

## Exercícios disponíveis

### 01_Fundamentos

| # | Exercício | Conceitos |
|---|---|---|
| 01 | [HelloWorld](01_Fundamentos/01_HelloWorld) | `Result`, `var`, `const`, concatenação, `Format`, `Concat`, `procedure`, `out`, DUnitX e VCL |

Novos exercícios e categorias serão adicionados conforme o desenvolvimento do laboratório.

---

## Dicas de estudo

1. Leia o README do exercício antes de começar.
2. Observe os comentários existentes nos arquivos.
3. Entenda a finalidade de cada arquivo antes de modificá-lo.
4. Tente implementar suas próprias soluções.
5. Execute os testes DUnitX para verificar os resultados.
6. Experimente alterar o código propositalmente para observar como os testes identificam os erros.
7. Utilize a interface VCL para praticar chamadas e interações com componentes.
8. Crie suas próprias variações e novos testes.

**Não se limite a fazer os testes passarem. Procure entender por que cada implementação funciona e quais são as diferenças entre elas.**

---

## Licença

Este repositório utiliza a licença [MIT](LICENSE).

O DUnitX é um projeto de terceiros e possui licença própria, Apache 2.0.