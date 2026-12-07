object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 340
  ClientWidth = 433
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Button1: TButton
    Left = 8
    Top = 64
    Width = 75
    Height = 25
    Caption = 'Result'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 8
    Top = 246
    Width = 75
    Height = 25
    Caption = 'Const'
    TabOrder = 1
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 8
    Top = 159
    Width = 75
    Height = 25
    Caption = 'Var'
    TabOrder = 2
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 350
    Top = 307
    Width = 75
    Height = 25
    Caption = 'Close'
    TabOrder = 3
    OnClick = Button4Click
  end
  object Memo1: TMemo
    Left = 89
    Top = 49
    Width = 336
    Height = 56
    TabOrder = 4
  end
  object Memo2: TMemo
    Left = 89
    Top = 145
    Width = 336
    Height = 56
    TabOrder = 5
  end
  object Memo3: TMemo
    Left = 89
    Top = 233
    Width = 336
    Height = 56
    TabOrder = 6
  end
end
