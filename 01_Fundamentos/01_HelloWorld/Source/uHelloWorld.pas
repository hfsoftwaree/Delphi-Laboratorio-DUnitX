
unit uHelloWorld;

///////////////////////////////////////////////////////////////
// Este arquivo contém as funções e procedures que serão
// utilizadas e validadas pelos testes unitários DUnitX.
//
// Crie ou altere o código neste arquivo para realizar seus
// experimentos e verificar os resultados através dos testes.
///////////////////////////////////////////////////////////////

interface

function GetHelloWorld: string;
function GetHelloWorld1: string;
function GetHelloWorld2: string;
function GetHelloWorld3: string;
function GetHelloWorld4: string;
function GetHelloWorld5: string;
procedure GetHelloWorld6(out AMensagem: string);

implementation

uses
  System.SysUtils;

// - Retorna diretamente uma string literal através de Result.
// - Indicado quando não há necessidade de armazenar ou manipular
//   o conteúdo antes de retorná-lo.
function GetHelloWorld: string;
begin
  Result := 'Hello, World!';
end;

// - Armazena a mensagem em uma variável local e retorna seu conteúdo.
// - var: Permite armazenar valores que podem ser modificados durante
//   a execução do código, conforme a necessidade da aplicação.
function GetHelloWorld1: string;
var
  Mensagem: string;
begin
  Mensagem := 'Hello, World!';
  Result := Mensagem;
end;

// - Utiliza uma constante local para armazenar e retornar a mensagem.
// - const: Armazena um valor que não pode ser alterado durante
//   a execução do código. Indicado para valores fixos.
function GetHelloWorld2: string;
const
  Mensagem = 'Hello, World!';
begin
  Result := Mensagem;
end;

// - Constrói a mensagem utilizando o operador + para concatenar strings.
// - Indicado para unir textos, variáveis e outros valores do tipo string.
function GetHelloWorld3: string;
begin
  Result := 'Hello, ' + 'World!';
end;

// - Utiliza Format para montar uma string com marcadores de formatação.
// - %s: Representa uma string que será substituída pelo argumento
//   correspondente. Permite montar textos dinamicamente.
function GetHelloWorld4: string;
begin
  Result := Format('Hello, %s!', ['World']);
end;

// - Utiliza Concat para unir duas ou mais strings em uma única mensagem.
// - É uma alternativa ao operador + para concatenar textos.
function GetHelloWorld5: string;
begin
  Result := Concat('Hello, ', 'World', '!');
end;

// - Utiliza uma procedure com parâmetro out para fornecer um resultado
//   através de uma variável passada pelo código que fez a chamada.
// - Diferentemente de uma function, não utiliza Result para retornar
//   um valor. O parâmetro out recebe o conteúdo produzido pela procedure.
procedure GetHelloWorld6(out AMensagem: string);
begin
  AMensagem := 'Hello, World!';
end;

end.

