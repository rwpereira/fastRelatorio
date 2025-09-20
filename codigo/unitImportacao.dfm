object formProcImportar: TformProcImportar
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Importa'#231#227'o'
  ClientHeight = 442
  ClientWidth = 585
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 585
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 32
      Top = 16
      Width = 97
      Height = 13
      Caption = 'Selecione o arquivo:'
    end
    object dbeCaminho: TcxTextEdit
      Left = 151
      Top = 11
      Properties.ReadOnly = True
      Style.Color = clWhite
      StyleDisabled.Color = clWindow
      TabOrder = 0
      Width = 370
    end
    object btnProcurar: TcxButton
      Left = 521
      Top = 12
      Width = 18
      Height = 19
      Caption = '...'
      TabOrder = 1
      OnClick = btnProcurarClick
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 41
    Width = 585
    Height = 363
    Align = alClient
    TabOrder = 1
    object gd: TcxGridTableView
      Navigator.Buttons.CustomButtons = <>
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsView.NoDataToDisplayInfoText = ' '
      OptionsView.GroupByBox = False
      object gdImportar: TcxGridColumn
        Caption = 'Importar'
        DataBinding.ValueType = 'Integer'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Properties.ValueChecked = '1'
        Properties.ValueGrayed = '0'
        Properties.ValueUnchecked = 0
      end
      object gdGuid: TcxGridColumn
        Caption = 'guid'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
      end
      object gdNome: TcxGridColumn
        Caption = 'Relat'#243'rio'
        PropertiesClassName = 'TcxTextEditProperties'
        Width = 482
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = gd
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 404
    Width = 585
    Height = 38
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    DesignSize = (
      585
      38)
    object btnFechar: TcxButton
      Left = 496
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Cancel = True
      Caption = 'Fechar'
      TabOrder = 1
      OnClick = btnFecharClick
    end
    object btnAbrir: TcxButton
      Left = 416
      Top = 6
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Importar'
      OptionsImage.Glyph.SourceDPI = 96
      OptionsImage.Glyph.Data = {
        89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
        6100000015744558745469746C6500446F776E6C6F61643B4172726F773BEC8F
        1AD00000023949444154785E75534D681341187DB3C98A37C18358A197D2AA85
        A220463C252D6AC5D26841F0E2A958905044114F9E440A82964A2E22A2077B11
        29D22262A968D5A412436D14FCA944A836C664B149BAA469F3373FCE245D1C08
        79F0F83EBE8FF786997D4B84105020844003A9B111DC691C9D010D63CF7A6AB3
        D1A7DDB3B2673AE56C5AED640F1D6E68E0655315C22AEEEEE1817BD071637CB0
        5719E42CCA9B19902BA75F186A46CB0C25B6827CF52B8400B618DB50A9504898
        2343615599A49084FE06AE6BE33E2A38A054E7CF5C855DFA0281BAC19D870F6A
        122E77C1CB5153EA68C31B247EAE4EEC6DDF8D813E3FAC7C0CAB450B76318D84
        3D0FFFA983E8DCD381CF0BD664B32BF0F8C75C4088E861BEF56FAB30F3E09C41
        080E0182D29A81278F13C9F4D27A60F30A0D5F41CC4D256D2B59189C9BFD2DB5
        04555691AC8231819793299EB58A438B914C0680D00D74F0E9FB4BA1E5B87DEB
        5BCC06E50C8C732C84B358FE51188BCD58AFB52C341AF407DA95338D3E4F8F7C
        7A6FCFAFA42AF89328E2C31B3BB618C95E07503D74729780829E284585E3E7DA
        107CB75FB5AE034777EEF30FB7157ACEB66E7478B6ABA1EB76B80B9EFE165D07
        A7D1236C6CD2E5E96BB9D0E5DB7171332F2E67A71BE839708F4EF95E11837819
        15608C4B8A1AB9EC29ADD78D751A0A5E8A1D7172A027D1CC66CADEDE639DC8E5
        53A08C81720EE690A94A313351F0AA6C493618885F71FBEDDD78C4C79D931505
        A4B07E3AE7808C79A859902A8F6E7E3F01C0D47E65557508C9AA64C919FC03C9
        195863EE9BB9A50000000049454E44AE426082}
      TabOrder = 0
      OnClick = btnAbrirClick
    end
  end
  object qryAbrir: TFDQuery
    Connection = dm.cnn
    Left = 228
    Top = 188
  end
  object storage: TFDStanStorageBinLink
    Left = 308
    Top = 188
  end
  object dsAbrir: TDataSource
    DataSet = qryAbrir
    Left = 472
    Top = 136
  end
  object open: TOpenDialog
    Filter = 'Fast Relat'#243'rio|*.fsr'
    Title = 'Selecione o relat'#243'rio'
    Left = 352
    Top = 136
  end
  object qry: TFDQuery
    Connection = dm.cnn
    Left = 172
    Top = 188
  end
end
