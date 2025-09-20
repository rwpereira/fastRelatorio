object formTabelas: TformTabelas
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Tabelas'
  ClientHeight = 299
  ClientWidth = 635
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object cxButton1: TcxButton
    Left = 56
    Top = 152
    Width = 75
    Height = 25
    Caption = 'listar'
    TabOrder = 0
    OnClick = cxButton1Click
  end
  object Memo1: TMemo
    Left = 192
    Top = 8
    Width = 417
    Height = 283
    Lines.Strings = (
      'Memo1')
    TabOrder = 1
  end
end
