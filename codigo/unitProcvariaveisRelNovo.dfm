object formProcVariaveisRelNovo: TformProcVariaveisRelNovo
  Left = 672
  Top = 263
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Vari'#225'vel'
  ClientHeight = 176
  ClientWidth = 271
  Color = clWhite
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  DesignSize = (
    271
    176)
  PixelsPerInch = 96
  TextHeight = 13
  object btnFechar: TcxButton
    Left = 191
    Top = 144
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Fechar'
    TabOrder = 2
    OnClick = btnFecharClick
  end
  object btnGravar: TcxButton
    Left = 115
    Top = 144
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Gravar'
    TabOrder = 1
    OnClick = btnGravarClick
  end
  object grpVariavel: TGroupBox
    Left = 5
    Top = 5
    Width = 261
    Height = 137
    Color = clWhite
    ParentColor = False
    TabOrder = 0
    object dbeVariavel: TcxTextEdit
      Left = 85
      Top = 25
      Properties.CharCase = ecLowerCase
      TabOrder = 0
      Width = 150
    end
    object cxLabel2: TcxLabel
      Left = 42
      Top = 26
      Caption = 'Nome:'
      Transparent = True
    end
    object cxLabel3: TcxLabel
      Left = 52
      Top = 85
      Caption = 'Tipo'
      Transparent = True
    end
    object dbeTipo: TcxComboBox
      Left = 85
      Top = 85
      Properties.Items.Strings = (
        'Texto'
        'Check'
        'Data'
        'Hora'
        'Lista'
        'Op'#231#227'o'
        'Texto Longo'
        'Sele'#231#227'o')
      Properties.OnEditValueChanged = dbeTipoPropertiesEditValueChanged
      TabOrder = 2
      Width = 150
    end
    object dbeDescricao: TcxTextEdit
      Left = 84
      Top = 55
      Properties.MaxLength = 100
      TabOrder = 1
      Width = 150
    end
    object cxLabel1: TcxLabel
      Left = 22
      Top = 55
      Caption = 'Descri'#231#227'o:'
      Transparent = True
    end
  end
  object PageControl1: TPageControl
    Left = 8
    Top = 182
    Width = 737
    Height = 345
    ActivePage = TabSheet1
    TabOrder = 3
    Visible = False
    object TabSheet1: TTabSheet
      Caption = 'TabSheet1'
      object grpPosicao: TGroupBox
        Left = 545
        Top = 76
        Width = 160
        Height = 200
        Caption = 'Posi'#231#227'o:'
        Color = clWhite
        ParentColor = False
        TabOrder = 0
        object dbeEsquerda: TcxSpinEdit
          Left = 79
          Top = 20
          TabOrder = 0
          Width = 60
        end
        object cxLabel9: TcxLabel
          Left = 21
          Top = 20
          Caption = 'Esquerda:'
        end
        object cxLabel10: TcxLabel
          Left = 27
          Top = 55
          Caption = 'Superior:'
        end
        object dbeSuperior: TcxSpinEdit
          Left = 79
          Top = 55
          TabOrder = 3
          Width = 60
        end
        object dbeLargura: TcxSpinEdit
          Left = 79
          Top = 90
          TabOrder = 4
          Width = 60
        end
        object cxLabel11: TcxLabel
          Left = 30
          Top = 90
          Caption = 'Largura:'
        end
        object dbeAltura: TcxSpinEdit
          Left = 79
          Top = 125
          TabOrder = 6
          Width = 60
        end
        object cxLabel12: TcxLabel
          Left = 39
          Top = 125
          Caption = 'Altura:'
        end
        object dbeColunas: TcxSpinEdit
          Left = 79
          Top = 157
          Enabled = False
          Properties.MinValue = 1.000000000000000000
          TabOrder = 8
          Value = 1
          Width = 60
        end
        object cxLabel13: TcxLabel
          Left = 30
          Top = 157
          Caption = 'Colunas'
        end
      end
      object grpSQL: TGroupBox
        Left = 5
        Top = 76
        Width = 535
        Height = 200
        Caption = 'SQL:'
        Color = clWhite
        ParentColor = False
        TabOrder = 1
        object dbeCampoChave: TcxTextEdit
          Left = 82
          Top = 160
          Enabled = False
          TabOrder = 1
          Width = 150
        end
        object cxLabel6: TcxLabel
          Left = 12
          Top = 160
          Caption = 'Campo chave'
        end
        object dbeCampoDescricao: TcxTextEdit
          Left = 372
          Top = 160
          Enabled = False
          TabOrder = 3
          Width = 150
        end
        object cxLabel7: TcxLabel
          Left = 277
          Top = 160
          Caption = 'Campo Descri'#231#227'o'
        end
        object dbeSQL: TcxMemo
          Left = 48
          Top = 17
          Enabled = False
          ParentFont = False
          Properties.ScrollBars = ssVertical
          Style.Font.Charset = ANSI_CHARSET
          Style.Font.Color = clBlack
          Style.Font.Height = -11
          Style.Font.Name = 'Courier New'
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 0
          Height = 128
          Width = 474
        end
        object cxLabel8: TcxLabel
          Left = 12
          Top = 34
          Caption = 'SQL:'
        end
      end
      object btnSQL: TcxButton
        Left = 522
        Top = 281
        Width = 75
        Height = 25
        Caption = 'SQL'
        Enabled = False
        TabOrder = 2
        OnClick = btnSQLClick
      end
      object dbeValorPadrao: TcxTextEdit
        Left = 77
        Top = 15
        TabOrder = 3
        Width = 130
      end
      object cxLabel4: TcxLabel
        Left = 5
        Top = 15
        Caption = 'Valor padr'#227'o'
      end
      object cxLabel5: TcxLabel
        Left = 219
        Top = 15
        Caption = 'Coment'#225'rio:'
      end
      object dbeComentario: TcxTextEdit
        Left = 282
        Top = 15
        TabOrder = 6
        Width = 150
      end
      object chkFiltro: TcxCheckBox
        Left = 456
        Top = 15
        Caption = 'Filtro ?'
        TabOrder = 7
      end
      object chkObrigatorio: TcxCheckBox
        Left = 544
        Top = 15
        Caption = 'Obrigat'#243'rio?'
        TabOrder = 8
      end
    end
  end
end
