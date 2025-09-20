object formProcVariaveisRel: TformProcVariaveisRel
  Left = 534
  Top = 220
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Vari'#225'veis do relat'#243'rio'
  ClientHeight = 355
  ClientWidth = 423
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  DesignSize = (
    423
    355)
  PixelsPerInch = 96
  TextHeight = 13
  object gd: TcxGrid
    Left = 5
    Top = 3
    Width = 413
    Height = 315
    Anchors = [akLeft, akTop, akRight, akBottom]
    TabOrder = 0
    ExplicitWidth = 306
    object grid: TcxGridDBTableView
      OnDblClick = btnEditarClick
      Navigator.Buttons.CustomButtons = <>
      OnEditDblClick = gridEditDblClick
      DataController.DataSource = dsParam
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsView.NoDataToDisplayInfoText = ' '
      OptionsView.GroupByBox = False
      object gridFILTRO: TcxGridDBColumn
        Caption = 'Filtro'
        DataBinding.FieldName = 'FILTRO'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taRightJustify
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueGrayed = '0'
        Properties.ValueUnchecked = 0
        Visible = False
        Width = 39
      end
      object gridNOME: TcxGridDBColumn
        Caption = 'Vari'#225'vel'
        DataBinding.FieldName = 'NOME'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 130
      end
      object gridDESCRICAO: TcxGridDBColumn
        Caption = 'Descri'#231#227'o do campo'
        DataBinding.FieldName = 'DESCRICAO'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Width = 141
      end
      object gridTIPO: TcxGridDBColumn
        Caption = 'Tipo'
        DataBinding.FieldName = 'TIPO2'
        Width = 127
      end
      object gridOBRIGATORIO: TcxGridDBColumn
        Caption = 'Obrigat'#243'rio'
        DataBinding.FieldName = 'OBRIGATORIO'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taRightJustify
        Properties.ValueChecked = '1'
        Properties.ValueGrayed = '0'
        Visible = False
        Width = 76
      end
      object gridVALOR_PADRAO: TcxGridDBColumn
        Caption = 'Valor padr'#227'o'
        DataBinding.FieldName = 'VALOR_PADRAO'
        Visible = False
        Width = 108
      end
      object gridEsquerda: TcxGridDBColumn
        Caption = 'Esquerda'
        DataBinding.FieldName = 'POSICAO_X'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        Width = 55
      end
      object gridSuperior: TcxGridDBColumn
        Caption = 'Superior'
        DataBinding.FieldName = 'POSICAO_Y'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        Width = 55
      end
      object gridLargura: TcxGridDBColumn
        Caption = 'Largura'
        DataBinding.FieldName = 'LARGURA'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        Width = 55
      end
      object gridAltura: TcxGridDBColumn
        Caption = 'Altura'
        DataBinding.FieldName = 'ALTURA'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Visible = False
        Width = 55
      end
    end
    object gdLevel1: TcxGridLevel
      GridView = grid
    end
  end
  object btnFechar: TcxButton
    Left = 340
    Top = 322
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Fechar'
    TabOrder = 4
    OnClick = btnFecharClick
    ExplicitLeft = 233
  end
  object btnNovo: TcxButton
    Left = 112
    Top = 322
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Novo'
    TabOrder = 1
    OnClick = btnNovoClick
    ExplicitLeft = 5
  end
  object btnEditar: TcxButton
    Left = 188
    Top = 322
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Editar'
    TabOrder = 2
    OnClick = btnEditarClick
    ExplicitLeft = 81
  end
  object btnExcluir: TcxButton
    Left = 264
    Top = 322
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Excluir'
    TabOrder = 3
    OnClick = btnExcluirClick
    ExplicitLeft = 157
  end
  object dsParam: TDataSource
    DataSet = qryDados
    Left = 184
    Top = 200
  end
  object qryDados: TFDQuery
    Connection = dm.cnn
    SQL.Strings = (
      
        'select i_fs_relatorio_parametro, nome, descricao, tipo, comentar' +
        'io, obrigatorio, valor_padrao, sql_campo, sql_chave, sql_descric' +
        'ao,'
      
        '      (case tipo when '#39'D'#39' then '#39'Data'#39' when '#39'H'#39' then '#39'Hora'#39' when ' +
        #39'O'#39' then '#39'Op'#231#227'o'#39' when '#39'T'#39' then '#39'Texto'#39' when '#39'C'#39' then '#39'Check'#39' whe' +
        'n '#39'L'#39' then '#39'Lista'#39'  when '#39'S'#39' then '#39'Sele'#231#227'o'#39' when '#39'A'#39' then '#39'Texto' +
        ' Longo'#39' else tipo end) tipo2, coalesce(filtro,0) filtro, posicao' +
        '_x, posicao_y, largura, altura, coalesce(colunas,1) colunas'
      ' from fs_relatorio_parametro'
      'where i_fs_relatorio = :w_guid'
      'order by ordem, i_fs_relatorio_parametro')
    Left = 120
    Top = 192
    ParamData = <
      item
        Name = 'W_GUID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
