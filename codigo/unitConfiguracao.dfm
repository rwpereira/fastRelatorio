object formConfiguracao: TformConfiguracao
  Left = 0
  Top = 0
  Caption = 'Configura'#231#227'o'
  ClientHeight = 475
  ClientWidth = 583
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label3: TLabel
    Left = 48
    Top = 144
    Width = 73
    Height = 13
    Caption = 'aviso_tamanho'
    FocusControl = cxDBSpinEdit2
  end
  object Label4: TLabel
    Left = 48
    Top = 184
    Width = 76
    Height = 13
    Caption = 'master_cor_par'
    FocusControl = dbeMasterCorPar
  end
  object Label5: TLabel
    Left = 48
    Top = 224
    Width = 86
    Height = 13
    Caption = 'master_cor_impar'
    FocusControl = cxDBTextEdit2
  end
  object Label6: TLabel
    Left = 48
    Top = 264
    Width = 69
    Height = 13
    Caption = 'cor_cabecalho'
    FocusControl = cxDBTextEdit3
  end
  object Label7: TLabel
    Left = 48
    Top = 304
    Width = 55
    Height = 13
    Caption = 'cor_header'
    FocusControl = cxDBTextEdit4
  end
  object Label8: TLabel
    Left = 48
    Top = 344
    Width = 55
    Height = 13
    Caption = 'cor_rodape'
    FocusControl = cxDBTextEdit5
  end
  object Label9: TLabel
    Left = 48
    Top = 384
    Width = 82
    Height = 13
    Caption = 'texto_tam_fonte'
    FocusControl = cxDBSpinEdit3
  end
  object Label10: TLabel
    Left = 48
    Top = 424
    Width = 79
    Height = 13
    Caption = 'texto_cor_fonte'
    FocusControl = cxDBTextEdit6
  end
  object cxDBSpinEdit2: TcxDBSpinEdit
    Left = 48
    Top = 160
    DataBinding.DataField = 'aviso_tamanho'
    DataBinding.DataSource = ds
    TabOrder = 0
    Width = 121
  end
  object dbeMasterCorPar: TcxDBTextEdit
    Left = 48
    Top = 200
    DataBinding.DataField = 'master_cor_par'
    DataBinding.DataSource = ds
    TabOrder = 1
    Width = 121
  end
  object cxDBTextEdit2: TcxDBTextEdit
    Left = 48
    Top = 240
    DataBinding.DataField = 'master_cor_impar'
    DataBinding.DataSource = ds
    TabOrder = 2
    Width = 121
  end
  object cxDBTextEdit3: TcxDBTextEdit
    Left = 48
    Top = 280
    DataBinding.DataField = 'cor_cabecalho'
    DataBinding.DataSource = ds
    TabOrder = 3
    Width = 121
  end
  object cxDBTextEdit4: TcxDBTextEdit
    Left = 48
    Top = 320
    DataBinding.DataField = 'cor_header'
    DataBinding.DataSource = ds
    TabOrder = 4
    Width = 121
  end
  object cxDBTextEdit5: TcxDBTextEdit
    Left = 48
    Top = 360
    DataBinding.DataField = 'cor_rodape'
    DataBinding.DataSource = ds
    TabOrder = 5
    Width = 121
  end
  object cxDBSpinEdit3: TcxDBSpinEdit
    Left = 48
    Top = 400
    DataBinding.DataField = 'texto_tam_fonte'
    DataBinding.DataSource = ds
    TabOrder = 6
    Width = 121
  end
  object cxDBTextEdit6: TcxDBTextEdit
    Left = 48
    Top = 440
    DataBinding.DataField = 'texto_cor_fonte'
    DataBinding.DataSource = ds
    TabOrder = 7
    Width = 121
  end
  object dxColorEdit1: TdxColorEdit
    Left = 392
    Top = 140
    Properties.ImmediatePost = True
    TabOrder = 8
    Width = 121
  end
  object ColorBox1: TColorBox
    Left = 424
    Top = 167
    Width = 145
    Height = 22
    TabOrder = 9
  end
  object cxColorComboBox1: TcxColorComboBox
    Left = 224
    Top = 180
    Properties.CustomColors = <>
    TabOrder = 10
    Width = 121
  end
  object frxColorComboBox1: TfrxColorComboBox
    Left = 216
    Top = 288
    Width = 100
    Height = 21
  end
  object Panel1: TPanel
    Left = 8
    Top = 16
    Width = 561
    Height = 82
    BevelInner = bvLowered
    TabOrder = 12
    object Label2: TLabel
      Left = 26
      Top = 24
      Width = 75
      Height = 13
      Caption = 'Tempo m'#225'ximo:'
      FocusControl = dbeTempo
    end
    object dbeTempo: TcxDBTimeEdit
      Left = 104
      Top = 21
      DataBinding.DataField = 'tempo_maximo'
      DataBinding.DataSource = ds
      TabOrder = 0
      Width = 70
    end
  end
  object qry: TFDQuery
    Active = True
    Connection = dm.cnn
    UpdateObject = upd
    SQL.Strings = (
      'select * from fs_relatorio_config')
    Left = 288
    Top = 384
    object qryi_fs_relatorio_config: TIntegerField
      FieldName = 'i_fs_relatorio_config'
      Origin = 'i_fs_relatorio_config'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qrytempo_maximo: TTimeField
      AutoGenerateValue = arDefault
      FieldName = 'tempo_maximo'
      Origin = 'tempo_maximo'
    end
    object qryaviso_tamanho: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'aviso_tamanho'
      Origin = 'aviso_tamanho'
    end
    object qrymaster_cor_par: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'master_cor_par'
      Origin = 'master_cor_par'
      Size = 10
    end
    object qrymaster_cor_impar: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'master_cor_impar'
      Origin = 'master_cor_impar'
      Size = 10
    end
    object qrycor_cabecalho: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cor_cabecalho'
      Origin = 'cor_cabecalho'
      Size = 10
    end
    object qrycor_header: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cor_header'
      Origin = 'cor_header'
      Size = 10
    end
    object qrycor_rodape: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'cor_rodape'
      Origin = 'cor_rodape'
      Size = 10
    end
    object qrytexto_tam_fonte: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'texto_tam_fonte'
      Origin = 'texto_tam_fonte'
    end
    object qrytexto_cor_fonte: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'texto_cor_fonte'
      Origin = 'texto_cor_fonte'
      Size = 10
    end
  end
  object upd: TFDUpdateSQL
    InsertSQL.Strings = (
      'INSERT INTO fs_relatorio_config'
      
        '(tempo_maximo, aviso_tamanho, master_cor_par, master_cor_impar, ' +
        'cor_cabecalho, cor_header, cor_rodape, texto_tam_fonte, texto_co' +
        'r_fonte)'
      
        'VALUES (:NEW_tempo_maximo, :NEW_aviso_tamanho, :NEW_master_cor_p' +
        'ar, :NEW_master_cor_impar, :NEW_cor_cabecalho, :NEW_cor_header, '
      '  :NEW_cor_rodape, :NEW_texto_tam_fonte, :NEW_texto_cor_fonte)')
    ModifySQL.Strings = (
      'UPDATE fs_relatorio_config'
      
        'SET tempo_maximo = :NEW_tempo_maximo, aviso_tamanho = :NEW_aviso' +
        '_tamanho, '
      
        '  master_cor_par = :NEW_master_cor_par, master_cor_impar = :NEW_' +
        'master_cor_impar, '
      
        '  cor_cabecalho = :NEW_cor_cabecalho, cor_header = :NEW_cor_head' +
        'er, '
      
        '  cor_rodape = :NEW_cor_rodape, texto_tam_fonte = :NEW_texto_tam' +
        '_fonte, '
      '  texto_cor_fonte = :NEW_texto_cor_fonte'
      'WHERE i_fs_relatorio_config = :OLD_i_fs_relatorio_config')
    DeleteSQL.Strings = (
      'DELETE FROM fs_relatorio_config'
      'WHERE i_fs_relatorio_config = :OLD_i_fs_relatorio_config')
    FetchRowSQL.Strings = (
      
        'SELECT i_fs_relatorio_config, tempo_maximo, aviso_tamanho, maste' +
        'r_cor_par, '
      '  master_cor_impar, cor_cabecalho, cor_header, cor_rodape, '
      '  texto_tam_fonte, texto_cor_fonte'
      'FROM fs_relatorio_config'
      'WHERE i_fs_relatorio_config = :OLD_i_fs_relatorio_config')
    Left = 328
    Top = 384
  end
  object ds: TDataSource
    DataSet = qry
    Left = 368
    Top = 384
  end
end
