unit uPrincipal;

///////////////////////////////////////////////////////////////
// EXERCITE SUA CRIATIVIDADE!
//
// Este arquivo contém a interface gráfica (VCL) do projeto.
//
// Utilize os componentes disponíveis no formulário ou adicione
// novos componentes para criar suas próprias interações.
//
// Faça chamadas das funções e procedures implementadas em
// uHelloWorld.pas e apresente os resultados utilizando os
// componentes visuais do Delphi, como Edit, Label, Memo,
// Button, ShowMessage e outros de sua preferência.
//
// Experimente diferentes maneiras de chamar as funções,
// exibir os resultados e interagir com o usuário.
//
// Este espaço é livre para seus experimentos!
///////////////////////////////////////////////////////////////

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Memo1: TMemo;
    Memo2: TMemo;
    Memo3: TMemo;
    procedure Button1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

uses
  uHelloWorld;

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
begin
  Memo1.Lines.Text := GetHelloWorld;

  ShowMessage('Retorno direto: a função atribui o texto diretamente ao Result.'
    +
    sLineBreak + sLineBreak + GetHelloWorld);
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  Memo3.Lines.Text := GetHelloWorld1;

  ShowMessage('Utilizando variável local (var): o texto é armazenado em uma variável antes de ser atribuído ao Result.'
    +
    sLineBreak + sLineBreak + GetHelloWorld1);
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  Memo2.Lines.Text := GetHelloworld2;

  ShowMessage('Utilizando constante (const): o texto é definido como uma constante e depois atribuído ao Result.'
    +
    sLineBreak + sLineBreak + GetHelloWorld2);
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  Close;
end;

end.

