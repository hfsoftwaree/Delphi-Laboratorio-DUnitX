unit TestHelloWorld;

///////////////////////////////////////////////////////////////
// Este arquivo contém os testes unitários realizados com DUnitX.
//
// Faça aqui as chamadas das funções e procedures implementadas
// em uHelloWorld.pas e utilize Assert para validar os resultados.
//
// Caso altere o código em uHelloWorld.pas, atualize os testes
// correspondentes para verificar o comportamento esperado.
///////////////////////////////////////////////////////////////

interface

uses
  DUnitX.TestFramework,
  uHelloWorld;

type
  [TestFixture]
  TTestHelloWorld = class
  public
    [Test]
    procedure TestGetHelloWorld;

    [Test]
    procedure TestGetHelloWorld1;

    [Test]
    procedure TestGetHelloWorld2;

    [Test]
    procedure TestGetHelloWorld3;

    [Test]
    procedure TestGetHelloWorld4;

    [Test]
    procedure TestGetHelloWorld5;

    [Test]
    procedure TestGetHelloWorld6;
  end;

implementation
procedure TTestHelloWorld.TestGetHelloWorld6;
var
  Mensagem: string;
begin
  GetHelloWorld6(Mensagem);
  Assert.AreEqual('Hello, World!', Mensagem);
end;

procedure TTestHelloWorld.TestGetHelloWorld;
begin
  Assert.AreEqual('Hello, World!', GetHelloWorld);
end;

procedure TTestHelloWorld.TestGetHelloWorld1;
begin
  Assert.AreEqual('Hello, World!', GetHelloWorld1);
end;

procedure TTestHelloWorld.TestGetHelloWorld2;
begin
  Assert.AreEqual('Hello, World!', GetHelloWorld2);
end;

procedure TTestHelloWorld.TestGetHelloWorld3;
begin
  Assert.AreEqual('Hello, World!', GetHelloWorld3);
end;

procedure TTestHelloWorld.TestGetHelloWorld4;
begin
  Assert.AreEqual('Hello, World!', GetHelloWorld4);
end;

procedure TTestHelloWorld.TestGetHelloWorld5;
begin
  Assert.AreEqual('Hello, World!', GetHelloworld5);
end;

initialization
  TDUnitX.RegisterTestFixture(TTestHelloWorld);

end.

