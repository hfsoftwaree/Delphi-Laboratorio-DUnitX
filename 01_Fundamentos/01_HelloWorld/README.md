# 01 - HelloWorld

Primeiro exercício do laboratório. O objetivo é aprender diferentes maneiras de retornar uma mensagem utilizando Delphi e entender como validar cada implementação com testes unitários DUnitX.

Embora o resultado seja sempre `Hello, World!`, cada implementação utiliza um recurso diferente da linguagem.

O exercício também apresenta a utilização de uma interface gráfica VCL para experimentar as chamadas das funções e procedures.

---

## O que este exercício ensina

Ao concluir este exercício, você terá praticado:

- Retorno de valores utilizando `Result`.
- Declaração e utilização de variáveis locais (`var`).
- Declaração e utilização de constantes (`const`).
- Concatenação de strings utilizando `+` e `Concat`.
- Formatação de strings utilizando `Format`.
- Diferenças entre `function` e `procedure`.
- Utilização de parâmetros `out`.
- Criação e execução de testes unitários com DUnitX.
- Chamadas de funções e procedures através de componentes VCL.

---

## Estrutura do exercício

```text
01_HelloWorld/
├── README.md
├── img/
│   ├── ConsoleResultError.PNG
│   ├── ConsoleResultOk.PNG
│   └── ConsoleResultVCL.PNG
│
├── Source/
│   └── uHelloWorld.pas
│
└── Tests/
    ├── HelloWorld_Tests.dpr
    ├── HelloWorld_Tests.dproj
    ├── HelloWorld_Tests.res
    ├── TestHelloWorld.pas
    ├── uPrincipal.pas
    └── uPrincipal.dfm
```

### Entendendo cada arquivo

| Arquivo | Finalidade |
|---|---|
| `uHelloWorld.pas` | Onde você deverá criar ou modificar as funções e procedures. |
| `TestHelloWorld.pas` | Onde serão realizadas as chamadas e validações dos resultados utilizando DUnitX. |
| `uPrincipal.pas` | Interface gráfica VCL para experimentar as implementações utilizando componentes visuais. |
| `uPrincipal.dfm` | Armazena a estrutura visual do formulário e seus componentes. |
| `HelloWorld_Tests.dpr` | Arquivo principal responsável pela inicialização e controle de execução do projeto. |
| `HelloWorld_Tests.dproj` | Armazena as configurações do projeto Delphi. |

**Atenção:** os próprios arquivos possuem comentários explicativos indicando onde você deve trabalhar.

O arquivo principal `.dpr` já está preparado para executar os testes ou abrir a interface gráfica. Não é necessário modificá-lo para realizar este exercício.

---

## 1. Implementação — Source/uHelloWorld.pas

Neste arquivo você encontrará sete implementações diferentes para produzir a mesma mensagem.

| Função / Procedure | Técnica utilizada | Conceito |
|---|---|---|
| `GetHelloWorld` | Atribuição direta ao `Result` | Retorno de função |
| `GetHelloWorld1` | Variável local (`var`) | Armazenamento de valores modificáveis |
| `GetHelloWorld2` | Constante local (`const`) | Armazenamento de valores fixos |
| `GetHelloWorld3` | Operador `+` | Concatenação de strings |
| `GetHelloWorld4` | Função `Format` | Formatação de strings |
| `GetHelloWorld5` | Função `Concat` | Concatenação de múltiplas strings |
| `GetHelloWorld6` | Procedure com `out` | Retorno através de parâmetro |

Todas as implementações produzem o mesmo resultado:

```text
Hello, World!
```

### Entendendo as diferenças

**GetHelloWorld — Retorno direto**

Utiliza `Result` para retornar diretamente uma string literal, sem necessidade de declarar variáveis ou constantes intermediárias.

**GetHelloWorld1 — Variável local (var)**

Armazena a mensagem em uma variável local antes de atribuí-la ao `Result`.

Uma variável permite que seu conteúdo seja modificado durante a execução do código.

**GetHelloWorld2 — Constante local (const)**

Armazena a mensagem em uma constante antes de atribuí-la ao `Result`.

Diferentemente de uma variável, seu valor não pode ser modificado durante a execução.

**GetHelloWorld3 — Concatenação com operador +**

Utiliza o operador `+` para unir duas ou mais strings.

É uma maneira simples de construir mensagens utilizando textos e variáveis.

**GetHelloWorld4 — Formatação com Format**

Utiliza a função `Format` para montar uma mensagem com marcadores de formatação.

Exemplo:

```pascal
Format('Hello, %s!', ['World']);
```

O marcador `%s` representa uma string que será substituída pelo argumento correspondente.

**GetHelloWorld5 — Concatenação com Concat**

Utiliza a função `Concat` para unir duas ou mais strings em uma única mensagem.

É uma alternativa ao operador `+` para concatenar textos.

**GetHelloWorld6 — Procedure com parâmetro out**

Diferentemente das funções anteriores, esta implementação utiliza uma `procedure`.

Ela não retorna um valor diretamente através de `Result`. Em vez disso, utiliza o parâmetro `out` para fornecer o resultado através de uma variável recebida na chamada.

Exemplo:

```pascal
var
  Mensagem: string;
begin
  GetHelloWorld6(Mensagem);
  Writeln(Mensagem);
end;
```

---

## 2. Testes automatizados — Tests/TestHelloWorld.pas

Neste arquivo são realizadas as chamadas das funções e procedures implementadas em `uHelloWorld.pas`.

Cada implementação possui seu próprio teste.

O DUnitX utiliza o atributo `[Test]` para identificar os métodos que devem ser executados como testes unitários.

### Exemplo de um teste

```pascal
procedure TTestHelloWorld.TestGetHelloWorld;
begin
  Assert.AreEqual('Hello, World!', GetHelloWorld);
end;
```

Neste exemplo:

- `Assert.AreEqual`: compara dois valores.
- Primeiro argumento: resultado esperado.
- Segundo argumento: resultado obtido através da função.

Se os valores forem iguais, o teste passa. Caso contrário, o DUnitX informa a falha.

### Testando uma procedure com out

Como `GetHelloWorld6` não retorna um valor diretamente, precisamos utilizar uma variável para receber o resultado.

```pascal
procedure TTestHelloWorld.TestGetHelloWorld6;
var
  Mensagem: string;
begin
  GetHelloWorld6(Mensagem);
  Assert.AreEqual('Hello, World!', Mensagem);
end;
```

Observe que primeiro chamamos a procedure e depois comparamos o conteúdo recebido pela variável `Mensagem`.

### Quantidade de testes

O exercício possui sete testes unitários, um para cada implementação.

---

## 3. Interface gráfica — VCL

O arquivo `uPrincipal.pas` disponibiliza um formulário para experimentar as chamadas das funções e procedures utilizando componentes visuais do Delphi.

O formulário inicial demonstra algumas chamadas utilizando:

- `TButton`: executar ações através de botões.
- `TMemo`: apresentar os resultados.
- `ShowMessage`: exibir mensagens em janelas.
- Eventos `OnClick`: executar código quando o usuário clica em um botão.

**Experimente!**

Você pode adicionar novos componentes, criar botões para as demais funções, utilizar `TEdit` para receber textos, `TLabel` para apresentar informações e desenvolver suas próprias interações.

A interface VCL é uma área livre para aprendizado e experimentação.

**Importante:** a interface gráfica não substitui os testes unitários. Ela permite visualizar os resultados, enquanto o DUnitX realiza as validações automáticas.

---

## 4. Como executar

1. Abra `Tests/HelloWorld_Tests.dproj` no Delphi 12.
2. Utilize `Project > Build` para compilar.
3. Execute o projeto.
4. Escolha uma das opções apresentadas no console.

### Menu de execução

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
| **1** | Executa os sete testes automatizados utilizando DUnitX. |
| **2** | Abre a interface gráfica VCL para experimentação. |
| **0** | Encerra o programa. |

---

## 5. Resultado esperado

Ao executar a opção 1, todos os sete testes deverão passar.

```text
Tests Found   : 7
Tests Ignored : 0
Tests Passed  : 7
Tests Leaked  : 0
Tests Failed  : 0
Tests Errored : 0
```

### Execução bem-sucedida

A imagem abaixo demonstra o resultado esperado quando todas as implementações passam nas validações do DUnitX.

![Execução dos testes DUnitX com sucesso](img/ConsoleResultOk.PNG)

### Experimente provocar um erro

Uma das melhores maneiras de aprender testes unitários é observar o que acontece quando uma implementação apresenta um erro.

Por exemplo, altere propositalmente:

```pascal
Result := 'Hello, World!';
```

Para:

```pascal
Result := 'Hello, World';
```

Execute novamente os testes.

O DUnitX deverá identificar a falha e mostrar a diferença entre o resultado esperado e o obtido.

A imagem abaixo demonstra um exemplo de falha identificada durante a execução dos testes.

![Exemplo de falha identificada pelo DUnitX](img/ConsoleResultError.PNG)

Depois, corrija o código e execute novamente.

### Resultado da interface gráfica VCL

A imagem abaixo demonstra a execução das implementações através da interface gráfica VCL.

![Interface gráfica VCL executando as implementações](img/ConsoleResultVCL.PNG)

---

## 6. Desafios para praticar

Utilize este exercício como ponto de partida para suas próprias implementações.

- [ ] Modifique a mensagem retornada por uma função e observe o resultado do teste.
- [ ] Crie uma nova função utilizando uma variável local.
- [ ] Crie uma função que receba o nome de uma pessoa como parâmetro.
- [ ] Experimente utilizar `Format` com mais de um argumento.
- [ ] Crie uma mensagem utilizando concatenação de várias strings.
- [ ] Crie uma procedure utilizando parâmetro `out`.
- [ ] Escreva um teste DUnitX para cada nova implementação.
- [ ] Adicione novos botões e componentes ao formulário VCL.
- [ ] Experimente receber informações através de `TEdit` e apresentar os resultados em `TMemo`.

---

## 7. O que você aprendeu

Ao finalizar este exercício, você terá conhecido diferentes maneiras de produzir e retornar strings no Delphi, além de compreender a diferença entre funções e procedures.

Também terá praticado a criação e execução de testes automatizados com DUnitX e experimentado a utilização de componentes visuais através da VCL.

**O objetivo não é apenas fazer o código funcionar, mas entender como ele funciona e quando utilizar cada recurso.**

---

[Voltar à categoria 01_Fundamentos](../README.md)

[Voltar ao README principal](../../README.md)