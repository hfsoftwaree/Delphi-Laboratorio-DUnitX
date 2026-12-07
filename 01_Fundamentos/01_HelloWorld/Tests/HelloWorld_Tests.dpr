
program HelloWorld_Tests;

///////////////////////////////////////////////////////////////
// ATENÇÃO: NÃO ALTERE O CÓDIGO DESTE ARQUIVO.
//
// Este é o arquivo principal do projeto, responsável pela
// inicialização da aplicação e pelo controle de execução.
//
// Utilize as opções disponíveis no menu para executar os
// testes unitários DUnitX ou abrir a interface gráfica VCL.
//
// Desenvolva suas funções e procedures em uHelloWorld.pas
// e realize suas chamadas e validações em TestHelloWorld.pas.
///////////////////////////////////////////////////////////////

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
  Vcl.Forms,
  DUnitX.TestFramework,
  DUnitX.Loggers.Console,
  DUnitX.RunResults,
  TestHelloWorld in 'TestHelloWorld.pas',
  uHelloWorld in '..\Source\uHelloWorld.pas',
  uPrincipal in 'uPrincipal.pas' {Form1};

var
  Runner: ITestRunner;
  Results: IRunResults;
  Opcao: string;

begin
  ExitCode := 0;

  Writeln('========================================');
  Writeln('          HELLOWORLD - DELPHI 12');
  Writeln('========================================');
  Writeln;
  Writeln('1 - Executar testes DUnitX (Console)');
  Writeln('2 - Abrir interface grafica (VCL)');
  Writeln('0 - Sair');
  Writeln;
  Write('Escolha uma opcao: ');

  Readln(Opcao);


  if Opcao = '1' then
  begin
    Writeln;
    Writeln('Executando testes DUnitX...');
    Writeln;

    Runner := TDUnitX.CreateRunner;
    Runner.UseRTTI := True;
    Runner.AddLogger(TDUnitXConsoleLogger.Create(True));

    Results := Runner.Execute;

    if not Results.AllPassed then
      ExitCode := 1
    else
      ExitCode := 0;

    Writeln;
    Writeln('Pressione ENTER para sair...');
    Readln;
  end
  else if Opcao = '2' then
  begin
    Application.Initialize;
    Application.MainFormOnTaskbar := True;
    Application.CreateForm(TForm1, Form1);
    Application.Run;
  end
  else if Opcao = '0' then
  begin
    Writeln('Encerrando...');
    ExitCode := 0;
  end
  else
  begin
    Writeln;
    Writeln('Opcao invalida!');
    Writeln('Pressione ENTER para sair...');
    Readln;
    ExitCode := 1;
  end;

end.

