object formEditarRelatorio: TformEditarRelatorio
  Left = 0
  Top = 0
  Caption = 'Relat'#243'rio'
  ClientHeight = 513
  ClientWidth = 1098
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Visible = True
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pg: TPageControl
    Left = 0
    Top = 0
    Width = 1098
    Height = 513
    ActivePage = tabVisualizacao
    Align = alClient
    TabHeight = 22
    TabOrder = 0
    OnChange = pgChange
    object tabEdicao: TTabSheet
      Caption = 'Edi'#231#227'o'
      ImageIndex = 6
      ParentShowHint = False
      ShowHint = True
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 1090
        Height = 28
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object Label1: TLabel
          Left = 470
          Top = 8
          Width = 25
          Height = 13
          Caption = 'Guid:'
        end
        object Label2: TLabel
          Left = 759
          Top = 8
          Width = 51
          Height = 13
          Caption = 'Categoria:'
        end
        object btnRegua: TcxImage
          Left = 10
          Top = 0
          Hint = 'Exibir r'#233'guas'
          TabStop = False
          AutoSize = True
          ParentShowHint = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
            0000001908020000004B8B1234000000017352474200AECE1CE9000000046741
            4D410000B18F0BFC6105000000097048597300000EC300000EC301C76FA86400
            00005F49444154484BE592490EC0200C03F3747E9E4660A1B22808702FCD5C20
            C69913A23CA2B81283402E16DFB844D65EEB38353C4C4B5D52C777DEDC710E9B
            C698185D78EEF213DC2C2A94710A1A19442DDEF22E6C177EEE1D815C2CFEEF52
            7D0069B0F2694C1615490000000049454E44AE426082}
          Properties.ReadOnly = True
          Properties.ShowFocusRect = False
          ShowHint = True
          Style.BorderStyle = ebsNone
          StyleFocused.BorderStyle = ebsNone
          TabOrder = 0
          OnClick = btnReguaClick
        end
        object btnOpcoesDesigner: TcxImage
          Left = 40
          Top = 0
          Hint = 'Op'#231#245'es do Designer'
          TabStop = False
          AutoSize = True
          ParentShowHint = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
            0000001908020000004B8B1234000000017352474200AECE1CE9000000046741
            4D410000B18F0BFC6105000000097048597300000EC300000EC301C76FA86400
            00012449444154484BED92BD6A024110C7F362E9F30EB1D5403A1BED7C01BB48
            1A91F31504C18FC2E2C40BA48E5550513CF103F30CE7CF9B735D75C8DE412AC9
            9F296667677FCCFE771FA2BFD33F2B9B32B09E2A1D22596872B05AC177FECD5F
            AC76E48FE53641C2B250F3D98A5BCE72B05E6A3EE79FAB8392F7212C925C7540
            C256D27492FB8EEBDD4FA3FB252013D0E7F1B0B61C2CF168B5DD37FB6396E166
            5FAC8F60319D34D85258BF7B044E8AC4D553282CA7475224DC2C4600640E9810
            8FBCDE983CED1D914C8435B3E596B03DC23B9E2295F78C2D531050A448628A34
            F0B224EE3FA1B3C20B16151E27ED5F3DDD3180323DDE3160A97A642BB3F74993
            2685A5FE09A1DF7A644B61753E27AFEFC3DBBFAA7A644BF7CB08A7C5EC3472B0
            32E9FE59517400839B95A5CA91173E0000000049454E44AE426082}
          Properties.ReadOnly = True
          Properties.ShowFocusRect = False
          ShowHint = True
          Style.BorderStyle = ebsNone
          StyleFocused.BorderStyle = ebsNone
          TabOrder = 1
          OnClick = btnOpcoesDesignerClick
        end
        object btnVariaveis: TcxImage
          Left = 70
          Top = 0
          Hint = 'Vari'#225'veis do relat'#243'rio'
          TabStop = False
          AutoSize = True
          ParentShowHint = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
            0000001908020000004B8B1234000000017352474200AECE1CE9000000046741
            4D410000B18F0BFC6105000000097048597300000EC300000EC301C76FA86400
            00012949444154484B63F84F3D306A16696080CC3A7E74079485031065D6F2D5
            1B4AF32BB84564F5AC6DA142D80061B3566DDE9F9090B061DD6A157D2B2B8F70
            A8283640D8ACC973A64928C911F42010E0336BCABC551B366C68686810E01060
            E010808AE20604DC3573D11A05098594825A281F2F206056495D0D030303C483
            4012186A4006908430D00001B34ACB2A7878F9808C86EE6993A74C6B9BBEB8B8
            6192A8A4AC96A135440132C06716D02101010146E67640F6999387AB3BFB1414
            14B878F870C5033EB316ACDC0AF4601A38B080FA434212815C4B476FAC1E0402
            7C665557B5413CA8A6A9A3AAAF975BDD2D2E25077497A8823644011AC06ED684
            19138096030D4A2F843A0A228E1F60372B3939DFC4C22E2A3917CA270EE0F323
            A960D42CD200F5CCFAFF1F0013FBD4276F4F27210000000049454E44AE426082}
          Properties.ReadOnly = True
          Properties.ShowFocusRect = False
          ShowHint = True
          Style.BorderStyle = ebsNone
          StyleFocused.BorderStyle = ebsNone
          TabOrder = 2
          OnClick = btnVariaveisClick
        end
        object btnOpcoesRel: TcxImage
          Left = 100
          Top = 0
          Hint = 'Op'#231#245'es do relat'#243'rio'
          TabStop = False
          AutoSize = True
          ParentShowHint = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
            0000001908020000004B8B1234000000017352474200AECE1CE9000000046741
            4D410000B18F0BFC6105000000097048597300000EC300000EC301C76FA86400
            00011049444154484BED93B10E82301040FD4B4D98FC04A35FC027F81384C441
            976E4CEA4AC2426492459D098338F4F0AE474A5368528C232F37DCB5D7570A65
            D1FE8FD9350D2FD75ED1156EBC5C1B4557B871BAE0954153716EBA7010A738B7
            1877C13393D14A8A2DDCCF586A17946729763835AA73B8DE158A64B4C4C052BB
            7884F678778F6CE23E6379A565718079EF8A031C84F2A25A6C9C2E9984B4EC26
            30D72EC88FB44112AA169B11973CAC69810A686A1CE95D4DADA7B04DB5F778B9
            F4FD9AEC62CC336A203F91C5FF8C0CBE605A16075008F8D41485F8E5DD9B7762
            2426DD09F3AEF2612992904ADA63850D5DAB81FB8C8F546FCE2ECEE91F7AA49C
            5B385D26F465075F6D8897CB93D93585B6FD021C8BE9747FAD57880000000049
            454E44AE426082}
          Properties.ReadOnly = True
          Properties.ShowFocusRect = False
          ShowHint = True
          Style.BorderStyle = ebsNone
          StyleFocused.BorderStyle = ebsNone
          TabOrder = 3
          OnClick = btnOpcoesRelClick
        end
        object btnPadrao: TcxImage
          Left = 130
          Top = 0
          Hint = 'Exibir a barra de ferramentas padr'#227'o'
          TabStop = False
          AutoSize = True
          ParentShowHint = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
            000000190806000000C4E98563000000017352474200AECE1CE9000000046741
            4D410000B18F0BFC6105000000097048597300000EC400000EC401952B0E1B00
            00001974455874536F6674776172650041646F626520496D6167655265616479
            71C9653C00000012744558745469746C650057696E646F773B466F726D3B57A1
            E6910000018849444154484BED94B14B026118C61FB5F382B2A2E81F68686808
            096A6E8D308A6A68A82D682A9A821A9A0A5CFB03220A6A8A0A696A69A8252B2D
            A1A24008424D4BCCC3D0EF3AEDD40F34DE3BF84C8E967EF0707C0FBC3CBCCF77
            77B6820E2CC6CE9F96F21F5213E4E2FD8F096C1CDE21A9E4B82346BB4BC6FC68
            0FFABB3BB9538184CC784FB130D10B259B87E86B67D395487DC27716C6F6D260
            D9AC82D49552B268906584DE54DC26186EB88271864051AF0CD73186AB28C3A5
            2E7F84A163711271552ECD1A41426C853CD2390DB134D3A51245ABF551D6E6EC
            169E93AC346B04A96B6CE518D3237DD83B7FE18E18C5CAD4F7380ED686CB4615
            24647CD9879DD52164B25FDC1167CE7B82FD750F3F552075D961BCB20866B324
            C461D2AB0866B374933AFE9766B37F5397BD8EBACC660D362920A7FE2EA8386B
            0409696B96107A88F09338F74F31B43649FCF413F29D5C04C3D83D0A40C9D4F6
            836C713562CAE3C680BB8B3B154888AAAA608C41D334EE88E17038E0743A2149
            741B126205E44EACE03FA406806F3540C5106FA0FEB90000000049454E44AE42
            6082}
          Properties.ReadOnly = True
          Properties.ShowFocusRect = False
          ShowHint = True
          Style.BorderStyle = ebsNone
          StyleFocused.BorderStyle = ebsNone
          TabOrder = 4
          Transparent = True
          OnClick = btnPadraoClick
        end
        object btnBarraTexto: TcxImage
          Left = 160
          Top = 0
          Hint = 'Exibir a barra de ferramentas de Textos'
          TabStop = False
          AutoSize = True
          ParentShowHint = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
            000000190806000000C4E98563000000017352474200AECE1CE9000000046741
            4D410000B18F0BFC6105000000097048597300000EC400000EC401952B0E1B00
            00001A744558745469746C65004368616E676554657874436173653B54657874
            3B9A7B093B0000023249444154484BED554D681341187D9BDD903F4DB4C11A28
            251EA4050F528A3DA8087A9228DEBD0A5EBC140C58281E0AA514A1F6E0A16229
            5EF452100F42B1D58306ACDB686B4BF38305256935DB34CDB6DDFC55F3B31B77
            C68D7FEC9646E9C93CF898D961E7BD79DF3C7699AA0AEC314CDAB8A76888D485
            FF488424FC5F53BEA30821F7DFE571BE67028AA268ABF563471129F715818524
            CA55167C24F9D78E0C4508E14C34056FEB41B4B63461EACDCA6F22644EDCC9B2
            4C8BCC8D0E61F859219BFC23AFD1D97608E3D302A4CD2D4C0C5E4093CB4EC916
            3FACE3F6F83B640B251082FD76336E5CEE44479B070CC37C27D160E884B46A29
            9181AFAB0536A608D66C4138265201527DF78348A47278D4EFC3F0B55308C5B6
            70738CA7AEFE84AE082189C437D0ECB2609F8DC3B9E31E1C501D4C06977F04A0
            EF4A1786BBCFE2B32A1408ADC1ED76219B2BEAB64C578410F19135ACA40AB8D8
            3B89C7AF9671C47B1881C5556C64B62991942F62E0C12CAE8F4C43D6EEA35AD5
            4FA0A1C8F3390163FED3783674094F6FF9109E7F0F8BDD81970B0955A8809E7B
            3388C645DCE93E8393C79A218A12BD9B5D3B097D4CAB6F2BF07A9CE0388ED689
            76B7DA12275ECC0B10D2797C2929B0DBAC6ABBB2882773B05A2DC8E44BBBBF93
            FE8773C86E1731F5F6133D19E9FBEC9288B4904430BA8A9820E1AAEF281C9C8C
            DE511E7161131D5E079C0E33469F8435969FD08D70B95CA6E42CCBC26432D179
            A552A12389676DAD1682DA736D0F71FE2B1ABFDFBAD010A903C0373CE931E42A
            3EE7D10000000049454E44AE426082}
          Properties.ReadOnly = True
          Properties.ShowFocusRect = False
          ShowHint = True
          Style.BorderStyle = ebsNone
          StyleFocused.BorderStyle = ebsNone
          TabOrder = 5
          Transparent = True
          OnClick = btnBarraTextoClick
        end
        object btnBarraBorda: TcxImage
          Left = 190
          Top = 0
          Hint = 'Exibir a barra de ferramentas de Bordas'
          TabStop = False
          AutoSize = True
          ParentShowHint = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
            000000190806000000C4E98563000000017352474200AECE1CE9000000046741
            4D410000B18F0BFC6105000000097048597300000EC400000EC401952B0E1B00
            000022744558745469746C6500426F72646572734F757473696465546869636B
            3B426F72646572733B030CD03B0000013E49444154484B63FC0F040C34064C50
            9AA660D41292005D2CC199BA8CCA2E421840D9FF1002C66580E8008AC26808C5
            70B9DF08C4C200787C02D60A7406103132323032413013103333833013030B0B
            083333B00231DE8C00F20936605872E1BF61E905280F01BA579C84B21000A44E
            2BFF0C94870970FA0497C34AC2CDA02C5480CF2324477CFB92E350161AC0630B
            1E9F60D75519630965A1013C9182DB27503D3D2B4F81E9F6A5101F342F3C02A6
            EBE71E04D35533F781697C0067123628B9004E49E7BAF4A122B80128B97FFFFE
            9BE1FA6413A8082AC01D5C38BC5F3F0FE20374802B784180E4D4D598640F65A1
            022E4E36280B1390EC1362E2001DE08C13DDA273E09C4C0AC0157F7853D7AFDF
            7F197EFEFA03C4BF197EFCFCC3F0FDC76F08FEFE8BE11B147FFD06C23F19BE00
            312E305AFD9204462D2101303000003AF8D71672E7278F0000000049454E44AE
            426082}
          Properties.ReadOnly = True
          Properties.ShowFocusRect = False
          ShowHint = True
          Style.BorderStyle = ebsNone
          StyleFocused.BorderStyle = ebsNone
          TabOrder = 6
          Transparent = True
          OnClick = btnBarraBordaClick
        end
        object btnBarraAlinhamento: TcxImage
          Left = 220
          Top = 0
          Hint = 'Exibir a barra de ferramentas de Alinhamento'
          TabStop = False
          AutoSize = True
          ParentShowHint = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
            000000190806000000C4E98563000000017352474200AECE1CE9000000046741
            4D410000B18F0BFC6105000000097048597300000EC400000EC401952B0E1B00
            00001C744558745469746C6500566572746963616C6C3B416C69676E3B43656E
            7465723B629BD40000024349444154484BED944F68134114C6BF24CB064D4249
            A242551014BC48CD4DF0543D88E2A58A4721620FB568D593226205BDB6077BD2
            A6A4143D8A9642A90A053DE8C58BADB7424D2F5A54147AC89FCD6667C6F766B6
            42936C6183F5D48F0C93BCCCBCDF7C6FFE4414095BACA8DF6FA9B621A1F45F20
            A14F170F1742E8B6AE68340ACBB2108944FCC8468586341A0D8C3E1BC0F2D74F
            E0943CF960770EB72E4DC0B66D3DA6450C692729A5F23C4FB9AEABEAF5BA6E04
            50D56A555D7E9053CBBFA74DFBF542E5877B54A552F167B6CAF2592DE2728CCF
            5CC7CAF7055A8889EDDFDD83FE3323BC3248E962E9E71BEC491EA6EF4A973148
            811BCF90D2EA026EE6EF52BB831BF9DB287D5BD4E5E2A4423528B18490D4770A
            A17281E6C2930E56D6E6B1E69420053B909494E2C2A5FF09A23C027500397176
            10A7FA86F444A11CEA0525A4A404387DEEAA89139C7BE93B397EF2228E1E3BEF
            67D8A8B69077734FF0FAE5985E2127235FD413849CCC3E1F23A022872E418C13
            36F17EFE293E7F9C36099A14582E5E25AFD01335ECB477D18AB93CA65CF4D110
            490E85F4E877877B128BC5B0B7EB081E8D4F61A23887C2E42B1CA0D3C57186B3
            334A4D3D1F80CD218197914F97E338A07BF237015FB65AAD86A1915E5CBB7201
            3FCA4B48D859140B6F51B8F701D96C568F6BD6A64E128904D2E93432998C6EC9
            64D23821A827EBD86175E972997B1FACD0CF4AB95CC6C3C7FDF8B2BA4830133B
            B42F87FB8345A45229136852680897919E16D033A30F013F8AF1785CBB6697ED
            141AD28902F7E45F6A1B1242C01FC903A57B01BEE82C0000000049454E44AE42
            6082}
          Properties.ReadOnly = True
          Properties.ShowFocusRect = False
          ShowHint = True
          Style.BorderStyle = ebsNone
          StyleFocused.BorderStyle = ebsNone
          TabOrder = 7
          Transparent = True
          OnClick = btnBarraAlinhamentoClick
        end
        object btnInspetorObjeto: TcxImage
          Left = 250
          Top = 0
          Hint = 'Exibir o Inspetor de objetos'
          TabStop = False
          AutoSize = True
          ParentShowHint = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
            000000190806000000C4E98563000000017352474200AECE1CE9000000046741
            4D410000B18F0BFC6105000000097048597300000EC400000EC401952B0E1B00
            000018744558745469746C6500496E73657274436F6C756D6E427265616B3BE3
            0116470000023D49444154484BED95CF6BD36018C79FD44A2914990719ECB05D
            4404612711F44FF0EA5D040F437020B8A1EC620F3D880711A643C1C3267AF0E0
            C9B347BD4CBC381085751DB5EBAF8C2D6992A5499AD7E779F2AE4DE2DB56855D
            861FFAE57DF2E4797F7CF3BE493581C0119391ED91727C2651EE491886B0F6A1
            02EBDF1B32339E0BD3133077F51C64B35999894193A4098240DC5AFE28AFFE0C
            AA775D575E25513E2ECCCB08C07483810E023050FBCE407B5244BC5F1C85B724
            A5D75F20C4CE6128701080E2F58BA02FCC732C44C8ED99C74F65F510D84F0ACF
            F3FA8F6BAB6989326AB3D111E57A47ECD99ED0B76BA2BDBD235A951A6BD78AEA
            1DC7E13E69C63A79F2EE2BAF989CE00F4A372F41BB54E4C381FD5953CB2FB896
            622534539A6EB73B72E39B5B35D44FA9AAD0A513DBB6654512A5135AE5613BFF
            EC13F468C598C27A78387719EAC5258E43DA13AC9979BECAF594534233A5B12C
            ABEFC438F007727CB18F6AA0837A19B559153BA876277242FD548C7442A84E57
            7569917398E5FCD9976FB816C7E3368DF28D374D13EEBFDA8095DB57A0D2B271
            B068000D83D3A772E0369A9CA359A93D3939090F563FC3A31BB3502814E84E82
            7F3A5DE57B77D809CD40F7CEAFBDE5DA614EE8C66FA09391A7AB6D76454BAA29
            45F58661C88A24CACF4A2613A5696F762D1F7496077A07852D3EB848B8704D68
            EC88D0348C1528F704DF785879FF0D7ED46D9919CFD4C409B87B6D16F2F9BCCC
            0C18FAA9F77D1F7ABD1EC787C44BE33139A04F7C2E97EB3F8538FFFFE3FF8AE3
            3209C02F36BAEFFD2EB06AE30000000049454E44AE426082}
          Properties.ReadOnly = True
          Properties.ShowFocusRect = False
          ShowHint = True
          Style.BorderStyle = ebsNone
          StyleFocused.BorderStyle = ebsNone
          TabOrder = 8
          Transparent = True
          OnClick = btnInspetorObjetoClick
        end
        object btnArvoreDados: TcxImage
          Left = 280
          Top = 0
          Hint = 'Exibir '#193'rvore de dados'
          TabStop = False
          AutoSize = True
          ParentShowHint = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
            0000001908020000004B8B1234000000017352474200AECE1CE9000000046741
            4D410000B18F0BFC6105000000097048597300000EC300000EC301C76FA86400
            0001C549444154484BED934F48024114C6A55B780842A490C0832041B76EDD82
            0EDE82E8541144748AA073970ED1A5831005FD23A3500BD40A41422A30A93023
            2A8842B0B0A9291D5A566DC03604FBC425565AC38D8E7E2CCBCEEC7BBF79EF7B
            BBBAC2FFA9C6D2A6DF58FCC52F5C8CB1FD2EE232D24D233BB0096723FC3520BF
            FE21759694BE6647DD2CD4C5136BB9B748FE3397FF10F9B34FBC99A0DB1640A5
            F7073954217596703A20DE4DCA8B72018A3384C8B0BC56489D95F4B7A99E0C15
            0B7C72928D2679AD903A8BEEB682958DCF711A903231E44B3C994B05C5CB71BA
            63CDC6EDC461904315AAC0F25A81E04F1E24B3935E76DCC3C236503001EA3367
            63335A581E8B94BE41512801C695EEC960078CC725DE4E6963617CF005089486
            64DC937BED74AB997A4DD824CB1A59F00B08E17C109F82101D8289C4D9883635
            B2DCE65C2A841C21DA07B3C4AB513CC029E2D003073459D0C06A294DADE43A8A
            C204D01D59AD070EFB64AE7A96CB8404B459A47CB37C66588639A0D984BD6A16
            7F7492153D3BECC47F0322665A1C050DA06BEA3690592327EB72A842EA2C4812
            2F59B89F2C3524EC3AB2589798D5DD4FEBC8BC91857AA5CCAD1C54AE8AAC3FA8
            C6D2A6FF63150A5F38D6C7FC8B5FF6380000000049454E44AE426082}
          Properties.ReadOnly = True
          Properties.ShowFocusRect = False
          ShowHint = True
          Style.BorderStyle = ebsNone
          StyleFocused.BorderStyle = ebsNone
          TabOrder = 9
          Transparent = True
          OnClick = btnArvoreDadosClick
        end
        object btnArvoreRelatorio: TcxImage
          Left = 310
          Top = 0
          Hint = 'Exibir '#193'rvore do Relat'#243'rio'
          TabStop = False
          AutoSize = True
          ParentShowHint = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
            0000001908020000004B8B1234000000017352474200AECE1CE9000000046741
            4D410000B18F0BFC6105000000097048597300000EC300000EC301C76FA86400
            0000E549444154484BEDD2390E824014C6713D9AA7F00A369ECB563B8F61654B
            07B285555613FC272C998419C220767C79B17899F931EFC55DB35E364B2F12EB
            7A7F4C946118DDB951E4565114755D7F46A13FC1C92DA0344DDF7DA2280A82C0
            B66D38CBB2549CDCE24E9EE76559F24B922409C3D0711CFA5996F11929A7B480
            4EB7E750711CBBAE4B7FC8E178EE2EF4515A8C295AEDA49EE7F13AD334F52C22
            5A6C1D8ED7B138DFF77FB278261CCB627788DA9698D7653F14229D752C1E4867
            89C574E45F565555F417CED8726268CEB5F8A3B68A2A1C986B716E4E7517FA48
            ACC5D92C9D34CD179D26D811B92F5D180000000049454E44AE426082}
          Properties.ReadOnly = True
          Properties.ShowFocusRect = False
          ShowHint = True
          Style.BorderStyle = ebsNone
          StyleFocused.BorderStyle = ebsNone
          TabOrder = 10
          Transparent = True
          OnClick = btnArvoreRelatorioClick
        end
        object btnSair: TcxImage
          Left = 421
          Top = 0
          Hint = 'Fechar esse relat'#243'rio'
          TabStop = False
          AutoSize = True
          ParentShowHint = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000019
            0000001908020000004B8B1234000000017352474200AECE1CE9000000046741
            4D410000B18F0BFC6105000000097048597300000EC300000EC301C76FA86400
            00009C49444154484B63F84F3D306AD6FFD76FDF6D3B79A760D611281F2FC069
            D683A7AFE6EDBC12D3BBD7A76907104145F1022C669DBDF1A463D59980D69D10
            53E066352081B6B63688626480C52C6423E0082A070340E3A02C24306A160241
            E560801CB3E05C2023644D070401D994BA6B2498850C8835EBCC8DC76D2BA994
            87200098B7E7529EB79101B0CCD97AE276FE4CCACA1C32C0A859A480FFFF0190
            789778803FC87C0000000049454E44AE426082}
          Properties.ReadOnly = True
          Properties.ShowFocusRect = False
          ShowHint = True
          Style.BorderStyle = ebsNone
          StyleFocused.BorderStyle = ebsNone
          TabOrder = 11
          Transparent = True
          OnClick = btnSairClick
        end
        object cboFormato: TcxComboBox
          Left = 348
          Top = 4
          Properties.DropDownListStyle = lsFixedList
          Properties.Items.Strings = (
            'PDF'
            'Excel'
            'HTML'
            'Word'
            'CSV'
            'TXT'
            'XML'
            'JPG'
            'DBF')
          TabOrder = 12
          Text = 'PDF'
          Width = 73
        end
        object dbeguid: TcxTextEdit
          Left = 501
          Top = 4
          Properties.AutoSelect = False
          Properties.ReadOnly = True
          Style.TextColor = clBlue
          TabOrder = 13
          Width = 230
        end
        object cxImage1: TcxImage
          Left = 728
          Top = 4
          Hint = 'Copiar para a '#225'rea de trabalho'
          TabStop = False
          AutoSize = True
          ParentShowHint = False
          Picture.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF6100000025744558745469746C6500436F70793B
            426172733B526962626F6E3B5374616E646172643B436C6F6E656D0EDF5B0000
            01B649444154785E7D90318B53411446CF7DD94D229AC24A2BC1CADE56248D8A
            76D65A2B6C6721DA0A82D66AA1A58DFD7656168B0B36D6AB85827F40566159F3
            E6CDBD9F929921210B4E33171EE7BC33D724B17E66B3D9E8F9EBBD0F9DD95C18
            104842180290109053FAF8E4C18D6B5B9C3C9DD07CE7CE65A0C9A9F06A7EF1F6
            F35560B4149899011D6093C9647CE1FC1952EAF9B37000A28266DD3F62C47432
            C2B303582BE89EBDF954B2657CF97EC8C1B79F88AE660702CE9D9D72FBE62526
            E35364DF10483E7F74FFCA7FB39FBEDA27E78C24D210EB02CC73418E6BB6B072
            07C8C474DC2DB3DD45881305960747802464566E00A3CC1572050A1145401390
            3C00080C095001010221897E88B5026D3E21832042C8A83308812850CE840721
            E1B1B18361080484B406435114B1BB2384043E6C1464CFE54314A87A304140CB
            66BADD11802B00B47AC292542D68FF368450D4820876DF1FF0F5C711B93FDA07
            721330785058519750E02613780A1EEE5CBF381E8F7F0103B06802A2EEE0F474
            0B54F090210588964D4AE9B0EFFBDF8D6B02EFD3F1DEBDC7BB73B15AA299AABD
            088645C906D814A4772FEFDE02B601033879A396BD2EF80B61825062DDA3F2C7
            0000000049454E44AE426082}
          Properties.ReadOnly = True
          Properties.ShowFocusRect = False
          ShowHint = True
          Style.BorderStyle = ebsNone
          StyleFocused.BorderStyle = ebsNone
          TabOrder = 14
          Transparent = True
          OnClick = cxImage1Click
        end
        object dbeCategoria: TcxLookupComboBox
          Left = 816
          Top = 4
          Properties.KeyFieldNames = 'i_fs_relatorio_categoria'
          Properties.ListColumns = <
            item
              Caption = 'Categoria'
              FieldName = 'fs_relatorio_categoria'
            end>
          Properties.ListSource = dsCategoria
          TabOrder = 15
          Width = 200
        end
      end
    end
    object tabVisualizacao: TTabSheet
      Caption = 'Visualiza'#231#227'o'
      ImageIndex = 1
      object frxPreview1: TfrxPreview
        Left = 0
        Top = 30
        Width = 1090
        Height = 451
        Align = alClient
        EachReportInTab = True
        OutlineVisible = False
        OutlineWidth = 120
        ThumbnailVisible = False
        FindFmVisible = False
        OnPageChanged = frxPreview1PageChanged
        UseReportHints = True
        OutlineTreeSortType = dtsUnsorted
        HideScrolls = False
      end
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 1090
        Height = 30
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        object ToolBar1: TToolBar
          Left = 10
          Top = 0
          Width = 799
          Height = 31
          Align = alNone
          ButtonHeight = 31
          ButtonWidth = 32
          Caption = 'ToolBar1'
          Customizable = True
          DockSite = True
          Images = img
          ParentShowHint = False
          ShowHint = True
          TabOrder = 0
          object btnImprimir: TToolButton
            Left = 0
            Top = 0
            Hint = 'Imprimir'
            AutoSize = True
            Caption = 'btnImprimir'
            ImageIndex = 0
            OnClick = btnImprimirClick
          end
          object btnSep01: TToolButton
            Left = 32
            Top = 0
            Width = 8
            ImageIndex = 4
            Style = tbsDivider
          end
          object btnDiminuirZoom: TToolButton
            Left = 40
            Top = 0
            Hint = 'Diminuir zoom'
            ImageIndex = 4
            OnClick = btnDiminuirZoomClick
          end
          object cboZoom: TcxComboBox
            Left = 72
            Top = 0
            Margins.Left = 10
            AutoSize = False
            Properties.Items.Strings = (
              '50%'
              '100%'
              '200%'
              '300%'
              '400%')
            Properties.OnEditValueChanged = cboZoomPropertiesEditValueChanged
            TabOrder = 0
            Height = 31
            Width = 57
          end
          object btnAumentarZoom: TToolButton
            Left = 129
            Top = 0
            Hint = 'Aumentar Zoom'
            Caption = 'btnAumentarZoom'
            ImageIndex = 5
            OnClick = btnAumentarZoomClick
          end
          object ToolButton2: TToolButton
            Left = 161
            Top = 0
            Width = 8
            ImageIndex = 4
            Style = tbsSeparator
          end
          object btnZoomPadrao: TToolButton
            Left = 169
            Top = 0
            Hint = 'Zoom padr'#227'o'
            ImageIndex = 6
            OnClick = btnZoomPadraoClick
          end
          object btnLarguraPagina: TToolButton
            Left = 201
            Top = 0
            Hint = 'Largura da P'#225'gina'
            ImageIndex = 7
            OnClick = btnLarguraPaginaClick
          end
          object btnPaginaInteira: TToolButton
            Left = 233
            Top = 0
            Hint = 'P'#225'gina inteira'
            ImageIndex = 8
            OnClick = btnPaginaInteiraClick
          end
          object ToolButton3: TToolButton
            Left = 265
            Top = 0
            Width = 8
            Caption = 'ToolButton3'
            ImageIndex = 4
            Style = tbsSeparator
          end
          object btnMiniatura: TToolButton
            Left = 273
            Top = 0
            Hint = 'Mostrar miniaturas'
            ImageIndex = 9
            OnClick = btnMiniaturaClick
          end
          object btnProcurar: TToolButton
            Left = 305
            Top = 0
            Hint = 'Localizar um texto'
            ImageIndex = 10
            OnClick = btnProcurarClick
          end
          object ToolButton5: TToolButton
            Left = 337
            Top = 0
            Width = 8
            Caption = 'ToolButton5'
            ImageIndex = 4
            Style = tbsSeparator
          end
          object ToolButton7: TToolButton
            Left = 345
            Top = 0
            Hint = 'Editar um relat'#243'rio j'#225' pronto'
            ImageIndex = 22
            OnClick = ToolButton7Click
          end
          object ToolButton8: TToolButton
            Left = 377
            Top = 0
            Width = 8
            Caption = 'ToolButton8'
            ImageIndex = 16
            Style = tbsSeparator
          end
          object ToolButton1: TToolButton
            Left = 385
            Top = 0
            Hint = 'Exportar para PDF'
            Caption = 'Exportar'
            DropdownMenu = popExportar
            ImageIndex = 3
            PopupMenu = popExportar
            Style = tbsDropDown
            OnClick = btnExportarPDFClick
          end
          object ToolButton4: TToolButton
            Left = 432
            Top = 0
            Width = 8
            Caption = 'ToolButton4'
            ImageIndex = 4
            Style = tbsSeparator
          end
          object btnPrimeiraPagina: TToolButton
            Left = 440
            Top = 0
            Hint = 'Primeira p'#225'gina'
            ImageIndex = 14
            OnClick = btnPrimeiraPaginaClick
          end
          object btnPaginaAnterior: TToolButton
            Left = 472
            Top = 0
            Hint = 'P'#225'gina anterior'
            Caption = 'btnPaginaAnterior'
            ImageIndex = 13
            OnClick = btnPaginaAnteriorClick
          end
          object dbePaginas: TcxTextEdit
            Left = 504
            Top = 0
            AutoSize = False
            Properties.Alignment.Horz = taCenter
            TabOrder = 1
            Height = 31
            Width = 50
          end
          object btnProximaPagina: TToolButton
            Left = 554
            Top = 0
            Hint = 'Pr'#243'xima p'#225'gina'
            ImageIndex = 11
            OnClick = btnProximaPaginaClick
          end
          object btnUltimaPagina: TToolButton
            Left = 586
            Top = 0
            Hint = #218'ltima p'#225'gina'
            ImageIndex = 12
            OnClick = btnUltimaPaginaClick
          end
          object ToolButton6: TToolButton
            Left = 618
            Top = 0
            Width = 8
            Caption = 'ToolButton6'
            ImageIndex = 13
            Style = tbsSeparator
          end
          object btnsair2: TToolButton
            Left = 626
            Top = 0
            Hint = 'Fechar esse relat'#243'rio'
            ImageIndex = 15
            OnClick = btnsair2Click
          end
        end
      end
    end
  end
  object frxReport1: TfrxReport
    Version = '6.9.3'
    DotMatrixReport = True
    EngineOptions.DoublePass = True
    IniFile = '\Software\Fast Reports'
    OldStyleProgress = True
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PreviewOptions.ZoomMode = zmPageWidth
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.Author = 'Fast Screen'
    ReportOptions.CreateDate = 39069.938386493060000000
    ReportOptions.LastChange = 39069.938386493060000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnProgress = frxReport1Progress
    Left = 132
    Top = 444
    Datasets = <>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object Memo1: TfrxMemoView
        AllowVectorExport = True
        Left = 132.283550000000000000
        Top = 90.708720000000000000
        Width = 94.488250000000000000
        Height = 18.897650000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Typ = []
        Memo.UTF8W = (
          'cvbcvbcvb')
        ParentFont = False
      end
    end
  end
  object frxDesigner1: TfrxDesigner
    DefaultScriptLanguage = 'PascalScript'
    DefaultFont.Charset = DEFAULT_CHARSET
    DefaultFont.Color = clWindowText
    DefaultFont.Height = -13
    DefaultFont.Name = 'Arial'
    DefaultFont.Style = []
    DefaultLeftMargin = 10.000000000000000000
    DefaultRightMargin = 10.000000000000000000
    DefaultTopMargin = 10.000000000000000000
    DefaultBottomMargin = 10.000000000000000000
    DefaultPaperSize = 9
    DefaultOrientation = poPortrait
    GradientEnd = 11982554
    GradientStart = clWindow
    TemplatesExt = 'fr3'
    Restrictions = [drDontCreateReport, drDontLoadReport, drDontPreviewReport]
    RTLLanguage = False
    MemoParentFont = False
    OnSaveReport = frxDesigner1SaveReport
    Left = 192
    Top = 444
  end
  object FD: TfrxFDComponents
    DefaultDatabase = dm.cnn
    Left = 420
    Top = 416
  end
  object Code: TfrxBarCodeObject
    Left = 732
    Top = 408
  end
  object OLE: TfrxOLEObject
    Left = 700
    Top = 408
  end
  object Rich: TfrxRichObject
    Left = 420
    Top = 456
  end
  object Cross: TfrxCrossObject
    Left = 500
    Top = 456
  end
  object Gauge: TfrxGaugeObject
    Left = 540
    Top = 456
  end
  object Tab: TfrxReportTableObject
    Left = 580
    Top = 408
  end
  object map: TfrxMapObject
    Left = 732
    Top = 456
  end
  object Cell: TfrxReportCellularTextObject
    Left = 620
    Top = 408
  end
  object Zip: TfrxZipCodeObject
    Left = 660
    Top = 408
  end
  object Check: TfrxCheckBoxObject
    Left = 460
    Top = 456
  end
  object gradient: TfrxGradientObject
    Left = 620
    Top = 456
  end
  object Matrix: TfrxDotMatrixExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    EscModel = 0
    GraphicFrames = False
    SaveToFile = False
    UseIniSettings = True
    Left = 580
    Top = 456
  end
  object dialogs: TfrxDialogControls
    Left = 660
    Top = 456
  end
  object chart: TfrxChartObject
    Left = 700
    Top = 456
  end
  object pdf: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = True
    PrintOptimized = False
    Outline = False
    Background = False
    HTMLTags = True
    Quality = 95
    Transparency = False
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    Left = 732
    Top = 352
  end
  object excel: TfrxXLSExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    ExportEMF = True
    OpenExcelAfterExport = True
    AsText = False
    Background = True
    FastExport = True
    PageBreaks = True
    EmptyLines = True
    SuppressPageHeadersFooters = False
    Left = 700
    Top = 352
  end
  object popExportar: TAdvPopupMenu
    Images = img
    MenuStyler = stilo
    Version = '2.6.6.0'
    Left = 732
    Top = 120
    object ExportarparaPDF1: TMenuItem
      Caption = 'Exportar para PDF'
      Hint = 'Exportar para PDF'
      ImageIndex = 3
      OnClick = btnExportarPDFClick
    end
    object ExportarparaExcel1: TMenuItem
      Caption = 'Exportar para Excel'
      Hint = 'Exportar para Excel'
      ImageIndex = 1
      OnClick = btnExportarExcelClick
    end
    object btnExportarHTML: TMenuItem
      Caption = 'Exportar para HTML'
      Hint = 'Exportar para HTML'
      ImageIndex = 2
      OnClick = btnExportarHTMLClick
    end
    object btnExportarWord: TMenuItem
      Caption = 'Exportar para Word'
      Hint = 'Exportar para Word'
      ImageIndex = 16
      OnClick = btnExportarWordClick
    end
    object btnExportarCSV: TMenuItem
      Caption = 'Exportar para CSV'
      Hint = 'exportar para CSV'
      ImageIndex = 17
      OnClick = btnExportarCSVClick
    end
    object btnExportarTXT: TMenuItem
      Caption = 'Exportar para TXT'
      Hint = 'Exportar para TXT'
      ImageIndex = 18
      OnClick = btnExportarTXTClick
    end
    object btnExportarXML: TMenuItem
      Caption = 'Exportar para XML'
      Hint = 'Exportar para XML'
      ImageIndex = 19
      OnClick = btnExportarXMLClick
    end
    object btnExportarJPG: TMenuItem
      Caption = 'Exportar para JPG'
      Hint = 'Exportar para JPG'
      ImageIndex = 20
      OnClick = btnExportarJPGClick
    end
    object ExportarparaDBF1: TMenuItem
      Caption = 'Exportar para DBF'
      ImageIndex = 21
      OnClick = ExportarparaDBF1Click
    end
  end
  object stilo: TAdvMenuOfficeStyler
    AntiAlias = aaNone
    AutoThemeAdapt = False
    Style = osOffice2010Blue
    Background.Position = bpCenter
    Background.Color = clWhite
    Background.ColorTo = clWhite
    ButtonAppearance.DownColor = 7131391
    ButtonAppearance.DownColorTo = 8122111
    ButtonAppearance.HoverColor = 9102333
    ButtonAppearance.HoverColorTo = 14285309
    ButtonAppearance.DownBorderColor = 3181250
    ButtonAppearance.HoverBorderColor = 5819121
    ButtonAppearance.CaptionFont.Charset = DEFAULT_CHARSET
    ButtonAppearance.CaptionFont.Color = clWindowText
    ButtonAppearance.CaptionFont.Height = -11
    ButtonAppearance.CaptionFont.Name = 'Segoe UI'
    ButtonAppearance.CaptionFont.Style = []
    IconBar.Color = clWhite
    IconBar.ColorTo = clWhite
    IconBar.CheckColor = 12775932
    IconBar.CheckBorder = 3577330
    IconBar.RadioColor = 12775932
    IconBar.RadioBorder = 3577330
    IconBar.SeparatorColor = 15197410
    SelectedItem.Color = 14285309
    SelectedItem.ColorTo = 9102333
    SelectedItem.ColorMirror = 9102333
    SelectedItem.ColorMirrorTo = 14285309
    SelectedItem.BorderColor = 5819121
    SelectedItem.Font.Charset = DEFAULT_CHARSET
    SelectedItem.Font.Color = clWindowText
    SelectedItem.Font.Height = -12
    SelectedItem.Font.Name = 'Segoe UI'
    SelectedItem.Font.Style = []
    SelectedItem.NotesFont.Charset = DEFAULT_CHARSET
    SelectedItem.NotesFont.Color = clWindowText
    SelectedItem.NotesFont.Height = -9
    SelectedItem.NotesFont.Name = 'Segoe UI'
    SelectedItem.NotesFont.Style = []
    SelectedItem.CheckColor = 12775932
    SelectedItem.CheckBorder = 3577330
    SelectedItem.RadioColor = 12775932
    SelectedItem.RadioBorder = 3577330
    RootItem.Color = 16643823
    RootItem.ColorTo = 15784647
    RootItem.GradientDirection = gdVertical
    RootItem.Font.Charset = DEFAULT_CHARSET
    RootItem.Font.Color = clBlack
    RootItem.Font.Height = -12
    RootItem.Font.Name = 'Segoe UI'
    RootItem.Font.Style = []
    RootItem.SelectedColor = 8122111
    RootItem.SelectedColorTo = 7131391
    RootItem.SelectedColorMirror = 7131391
    RootItem.SelectedColorMirrorTo = 8122111
    RootItem.SelectedBorderColor = 3181250
    RootItem.HoverColor = 14285309
    RootItem.HoverColorTo = 9102333
    RootItem.HoverColorMirror = 9102333
    RootItem.HoverColorMirrorTo = 14285309
    RootItem.HoverBorderColor = 5819121
    RootItem.HoverTextColor = clBlack
    Glyphs.SubMenu.Data = {
      5A000000424D5A000000000000003E0000002800000004000000070000000100
      0100000000001C0000000000000000000000020000000200000000000000FFFF
      FF0070000000300000001000000000000000100000003000000070000000}
    Glyphs.Check.Data = {
      7E000000424D7E000000000000003E0000002800000010000000100000000100
      010000000000400000000000000000000000020000000200000000000000FFFF
      FF00FFFF0000FFFF0000FFFF0000FFFF0000FDFF0000F8FF0000F07F0000F23F
      0000F71F0000FF8F0000FFCF0000FFEF0000FFFF0000FFFF0000FFFF0000FFFF
      0000}
    Glyphs.Radio.Data = {
      7E000000424D7E000000000000003E0000002800000010000000100000000100
      010000000000400000000000000000000000020000000200000000000000FFFF
      FF00FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FC3F0000F81F0000F81F
      0000F81F0000F81F0000FC3F0000FFFF0000FFFF0000FFFF0000FFFF0000FFFF
      0000}
    SideBar.Font.Charset = DEFAULT_CHARSET
    SideBar.Font.Color = clWhite
    SideBar.Font.Height = -19
    SideBar.Font.Name = 'Tahoma'
    SideBar.Font.Style = [fsBold, fsItalic]
    SideBar.Image.Position = bpCenter
    SideBar.Background.Position = bpCenter
    SideBar.SplitterColorTo = clBlack
    Separator.Color = 13224135
    Separator.ColorTo = 13224135
    Separator.GradientType = gtBoth
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    NotesFont.Charset = DEFAULT_CHARSET
    NotesFont.Color = clGray
    NotesFont.Height = -9
    NotesFont.Name = 'Segoe UI'
    NotesFont.Style = []
    MenuBorderColor = 11578279
    Left = 692
    Top = 176
  end
  object html: TfrxHTMLExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    OpenAfterExport = False
    FixedWidth = True
    Navigator = True
    Multipage = True
    Background = False
    Centered = False
    EmptyLines = True
    Print = False
    PictureType = gpPNG
    Outline = False
    Left = 660
    Top = 352
  end
  object img: TcxImageList
    SourceDPI = 96
    Height = 25
    Width = 25
    FormatVersion = 1
    DesignInfo = 11535068
    ImageInfo = <
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000002BD4944415478DA
          E555DF4F526118F60FE94EB871FC0F6C7AD3AA59D1D69877CC745E38E6185EE8
          869B51A31F606B8914DEB4B969692DD746CE91A3C91150612EA060CC420D150B
          528F88E720F8F47D87799471542CAD8B2E1E76F8DEF739CF81F77D9E5395BE20
          AB3A0CE16323C3A3FEDE14C483EEEE6E68B5DA8383324AC917DF42AED8DAD6D6
          068D4603E9368A3E671C0D4F02282B9A4C26B02C2BC0E3F14052EDD847912C5C
          35FBF07272B9FC76A1D5021CE1ADD2423E9F171F825E8B0587C3818E8E0ED4D5
          D5815E57265E71E154BF71739B47E0DB2E26E7390456F278FE3E8E2349894402
          7EBF1F6932E248720F1F1379B8BFF0B874D70BBD5E0F4952676727229108A2D1
          285C2E97889E9E1EE15C9234363606B55A8DEC0E8F1F9B3C56D23BF89A64A1E9
          F5A2B9B91967FF479C2F613A96C675B23D0DBD7ED4DF9FC28904F5E31932973C
          7C0B3CB8DD02EEBC5BC2B1841B8FBC089101D2613A3F6F6323C31D4DB0DBEDA8
          7FE845940C31B45C80977A2E9383DBED2E998948A0FB3B3B3B2BEEF3E1BDD6E9
          74E5047A179BCD5632717A46A1542ACB09D40856AB15FB69A152A9505B5B2B18
          442E9797132C160B34562F52643DD636382C7ECF20CBE52093C9303A3A8A7F34
          E97321FC950D3F73916B0F3C48B13BF8495771AB8814CB21B2C2C2F07609DA67
          F3F863919BC42834C4E68859E6481ECD2CE6C0904C8AAF6504F1B5F56D5CBECD
          E0B74462B118CC6633AE10CBAED3D05BDDC32792F5416234FF62313527625952
          CBE1A291414B4B4B31202B15191C1C44301844329984C160A808B49761187475
          75A12211DAC8F3BC80919111C4E371C1CC52A0B5818101B17FFF057CA2487B7B
          3B9C4EA7006ACD70388CF1F17149844221188D46B1BFA6A6A63291D6D6560C0D
          0D09A1408362F8D51B4C7C9892C48BE1D7502814426F7F7F3FAAABAB71EAED6A
          B4F9D0F474064DB603DC12302D80D61AFB7CF87F1CFF0B949F861EBE39D76B00
          00000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000004574944415478DA
          A5566B4C9357183ECBAE612EB04DD0D6A90C8CB06CC47F73CB20E512C4E93614
          44740143BB642C88CA568680B6611383230C984A0C74E03091189325C35DB2C5
          FDE307EED72CD2A938BC5037E9C59672E9ED6B7976CEF9EC673FDBDAB9FD78BF
          26E73BEFF33EE739CFFB7E2523232364CE1704FB65C11F9A5E23DA6EEE80B4C0
          A202902F4829FEC022EEBA05F1ADBA6F0C9A3E23F24E6642DA52AED1409EC31F
          E5DF2114478C358878C97830AC88CC50F49DF80AA4B31312B7E022E011827079
          82F2ACF05A6C4165582766540D5E13EBD0608BBBCE6743CA08BD884980141581
          3437470A432E5C00C9C9C1D237DF40846232283FE5ECF60731E70B7076AB0E2A
          9179281D3B7F2D86FADB52444D0A3FCE8347AB3C5B8CF65B1591A4AB0627A89C
          63D2A9C24FA7A85B82AC0E6564D20DA70F1377BDF8C3E6C1258B0717A7DD686D
          6DC5B8C381C64FF6E2F4A9AF412627418687A3DB233CCE0E7D03B2712336D3FB
          6A39D080A89A86474A4A0A562B1458AD54E2A5154A909212283A3AC44A8BF4B2
          05AA9E8FFA6F812A384B15747802B02D08882A373506BC82B8D9E50D20BBF755
          BCD7B30D85861CECF97957A4D40C99C93AE30DC8649E9AF161DF192D8E4F68E5
          8A3164B6C14E2984274C5215D986AE2BB558BA7FC9FD83BB285F75BF0977E604
          D99D5CB57BD16C2CC5FEB177F0F65016923F4A100FCD90D5864B30BBFCB20493
          D5C337E40EACC5733B9EBC5F617A4EA4729D52D0F45EBC1746182DEEE82ADD9A
          F1E31ABDF12B760F471DA31B7FBFE3C6F8D4148EF5F6F2A4A776D7E059B31965
          A55B62DB5BD7FC2988C5827E9A94DEDE8EF7CB4AE25B84242783D86C3879F468
          7C7B3C565F0F525707A2528158ADBCD280A12736A5D465CBB897526924252582
          B4B581E4E5E1A19462B62E9B3601FA6003D01B10DB7881B7323523B58CD3C30C
          2940FB53359A7ED98383E73FE6BF8F5484CD8710F83C03F78AE665E06CEADA16
          02B0CCFBA983FCF87B56C0ED593F1A7FD0E3C31FB7E3F8780DB69D2E44DC226E
          2128B5D04C18B895BACD322F707BFE45816F53D7317FDC707A25D09AE10AF44C
          D4A3E1B77CACF9E245C42CC2261C63EE90580B98E6AC45E029978F82FB38F8A4
          C3CB4D1802D83CF8168E99ABD16C2AC6F37B13621709311759FB65AC6FD216B8
          4E81FFA4C06CA65DA50EBF6C13FB664DDB0BD83D5A88EDDFBF0E55FF5AACEB5C
          21EB23591126CBF4BCA8B5F941D60E1FEF5ED63E97AD5EDE426C70868324563E
          8D67B63E8187DE09BB4CF36C386B9F8C35031EB7BA797FA6BE9C86ACD7B290B1
          7225562D5F8EEE2F8F48E07A5D23925EC9E4919891C17B56D6552D2D2DF83751
          C43E769B3681389D28A713DCD0D5055D13ED71AD166474140A9D0E3BABAA50B6
          F5DDF8AD1B2F0E7D760064C306DED6EC7331D0DD8DC4F47454AB2BA3DFC9A306
          FF70D5D682984C20EBD783E4E682D8EDD2C91E2704242D0DB9AA6CFCA72205F9
          F9A83E770E6ABD1EEAC387A1A65FCD0FE89F952D050562B17B271B3218F0B9BE
          09FF4BAE58D150BF0F49090952B0B57F00FF93598630A8500F0000000049454E
          44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000004BE4944415478DA
          9D56694C5457147E3FDAB431364DB71FB549FFD41813A3C4C4DAC020202D5369
          2D8BACB285A52C0E7B40962912D0D86169B194C5020144C5922A0DA5DA08162D
          A501DBB485619345762BABC336EB9B81AFF7BE713667A0944CCE9BE4DEB37CE7
          9CEF9CF798F5756045A5415B5B1B4385595668105A268668DC973B647437A5F7
          C64D0FF4262ACD3AE6656AEDEDF4AA1A830B4A1CADDE0BEE7A6C4E0AAF686B98
          DB2C2935607C1A30B9A4428E5860C030437C8C2EAA088E2E8867E5B8D77FDF60
          69ECA6E197664678E90012BEB4D34657AFAD43C6AE41A230A4C45DD0383AA107
          F615565A8B90CA3E2E5F2AF430E88E2DF4161400BDA007E52DFDE6F9B300CED7
          F2C1F7DF679AA0CB992B08CBB2063F34186615D3A352AF014AB516F2F2D36ABC
          9DB10B7BCFBD83933FBB22A4DE03664654992A2E90921BA735422A461502BF73
          45DE448069FE5439A4A20753CBAC3E5D2A7D730A4EF1CD849DD8FFC52E53A389
          2516C34F94185850708ADDA4179DD372B44FC8A1C2309AC7C79973DFD6203CD5
          19F167722DD34327AD930A94FEBA8AFC9B99700976837BC4519C8CE36D6E44E5
          7864210EBD1F04EF98771153C037D084F41A2CE19182947155452AA858C313B9
          1A1B969B251672962A6B4B6D5BB60F2E259E70AA3882D8DB41E6A5362EAFB164
          656521BE2E09C54349D8B20155B8301083D753771A7208AE19464879B7494F42
          CBC59C8150EC81D4EEE370BEB61F6F44EDC0538321A2F08C4199581FC1A16A0F
          5EF27D1E66902C4568E9EC601ABBFE64AEB7DE32E43046783444BADE3FAF40CF
          AC025D3372FC3D2D43D78498E995A950D8FC07722E45C1967F60F3E6A9C9703C
          9402F9F5713825B285B31F0F9F15E66E3C0F372700E1B51E247EE586633ECE08
          11DA20302575638353D52DC8BAE288A8BCF72010F110916987C28AABD8944F87
          5DD2C0E37F82E8BC83101655FC37012D7289924F431E94804A8D965732564BC4
          1532CA8B640349146A42480D927E8A447A532C32EE2472FF5B0E4209AB732EA5
          CE95DA3D419D53A6CFCB349895B2985E65F178458D472B2CD7D734326311B7BC
          51DC2B8067ADD3A60119B95A8B9CBE06968C9CCF9195312B55836EF47F88E347
          6475D08D30B6A8D4B38D8AE08700940C2523E57747ECCE7DCD6230868E1C452E
          D1A356638643AD753CB9AC22CE559CF31189925B3BC6413EAEE1A1682A12C23E
          57BC12B7C372101D722D6AD604F53861F52871FC9038A6EC1E243BED0161B82E
          C86ED1AB88EE7082F78F87615FB90756056F99CC913E082DCB8C545BEBA96751
          4B54DCCB8F2ECC07734A6E69D21132CE84CACB812FE045F7E736DE54B499532B
          C6A85526A8A9E3DE3939B791C5643EE98CE61797A373EA2F0CCA4630206F45CB
          7015D2AE76E06C4D1192455E483B5F68BAACE88322DBAA5C6FFA8D61D7E55823
          BFC71AA0615082DCEFEB71B62A1D1925C7E09F6407470F2BD8BB1FE2A6705B83
          35BA40CA4A5E8B3DCB4075BB12398D75C8BEEC89B00C7BF825F07022FC08DC42
          6DE1137B10E1D99F6E2F486DFB30F3F95D25A2BEB98FAF6FA7E2E2DD0F905669
          4D1CF2E02570846FAC03C2D2EDE11AF52112F36F6C2F0895136995B009BF888F
          A263E077DA01DEF13608CBB441C20547A496DAC037C509A70B6EC0E2D7CDFF95
          EC823A780B8AE0EC9F8D80E444886AF271B9B1C98C65FF02F67A918251389093
          0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000004064944415478DA
          AD555B6C5375182FC9B8DF94CBC386F14171217103E2030F3898404630382B6E
          020636E9340C37868C19076421239AC0E422892C3AE6247BC0189104C225107C
          30D90331314A0B53E860B7B2F5B65EB7F6F4F4B4FDF97DFFB3DED67650E2C377
          4ECFBFDFFDFBFDBEBFA6ABAB4B9328E2F1C41344D2417373337ACFB721769062
          12FBB0FB4278EC0CE070B716C28E25558D1F63C1301C7E05C35E0507AF1D490E
          69F2C8E871CAE8B649B0EB2A30634B4EAA9BD0ECD9E2D0BD6963FADC622E03A1
          083C8110AC634191D1D9FB35AA051F5A46831870CBE28FCD9D6FAA7F58C614F4
          B902783022E14A69693CBB68512C868202F4757C971A3C3C6D9A38B4EEF90499
          B312358423E0EC7CD40D2F25E39414D829F6A15B7542D21AB1B29B94B97D5652
          1EF27205C158B36BAEECC4177FAC4F6E292B9BA9541E6FBF4BC62347000FA9BA
          8B6565B057EE40ED9D121477E463EEF6A9F1824CE4B997E66924E57FED12EEDB
          FCD05BFC38555F8F689119D13051388AD9E583F37DAD10E585F999E7E65BB91C
          D2D2573069F7B2110D751A416AB59FBA372A87E192B8832134DCA846D3EDFAD4
          5A82E171E580AACCE0161DF4AA04D97D7D2BCA2F94C4DBEC576888724828DB7C
          DC6E45B49B8114556A357E8EA52D0BD5C24749D9393EC461F23A48B067E51E47
          DCE05B53355EDC374B3560CF89134F9C8D7BE306B46C9A89AD575761C5E925AA
          01A7F1C4AB029C89F97084946D01DCB34A70BE570A4BDDA7985F313D5E03D351
          85872CE0C10C3458FDB84B530F2E5E14C37BCA864827A66347C1837CA6C159F6
          D70A78700429FF358CBDB152FC4EAB3CDC7800BEC202D83EFE28E65D59B820BD
          012F2FE3D55F3503674EE0FFC1123F228427C694420FC6954C2211027CE3F862
          2478A430515A65AA9D46917510F207C6614051B1A83A0F896DA6D9763926456D
          AFE3E5A63CBCDB5A8E655FBE8A92F635F8F0372DEA6E564277A96C721A71E689
          CEDC139C4F94C1F16D1975F2D9CF0D38AEAFC15963038ADB57645E5A894E46A8
          1D930579EC4A0EC252F18B16DF3CD88BAF07766251E39C545C79A8D7BB3A7BA0
          EBE886EE9C4130B0AA4D9F5ECEE9051D04505BBEC2F765B9387A478B63FDDBD1
          68780795B78BF0F64F8558777E1916EF99155F559CF9AE4E2374EDF7C8890126
          A278C620244CA1DFD7AE05DF0683A78FC3B3AE18B9FBE7E0AD1FF35178322FB6
          71932AB18C26B7A797DAA13ABC3BE1AD56A2278EFE50552548C17BF3D1C50B4F
          4717AF903E72CCFB86D708DF76FFD855D2F3868812FF6FB31F7F997DF873D82F
          EE0B5E35DEA2D582DF4F0DF23C129E39435099F781E3832D82E6FC3DD4D428DE
          895BE8B90284E6CD154EACB5D5905F5A02FEE620725EAEA84ADC53B41F878E1C
          425641223939706C2B477FEB1944A64CC99EF1CF22E603FB44D6FCCEB6F2FF00
          E57C8B5703393C7D0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000001F84944415478DA
          DD554D4B5B4114CD4FE94F783F21CB2EB332D04D67D312114240A45A111E4DA2
          0F43CD74D1A00664A8494851CA44832610E4E147ED46986596B3EC7296EE4EE7
          8EE4451B93361F82EDC07D24F3EEC7CC3DF79C176BBF4FC6EE9B7BC0AE4FFBC7
          8836C4410B46F3FEC640C8833FE6167DD7A50F793CEE36CCA21F9427EC1A64D6
          B2182F72BC17524ABA32F44F3CACA394729B5299C10324D93C84EF416EB3698A
          8F6B031B747A630C545761B354C51F83C8D9E70299408065B86BF19BB7298C0C
          E29FCBAE15E44CEDA0043C6018EB4E15D98608E2B144DCC3EC1BF1CC0276AB0D
          8B8976D888BA1C8DCBD1D90DA265C75E1B80DB160F0DC8AF979CAF03D2E748A4
          7CC81F7A780017B528B3D216480B22AF87A3011476B67ACE84FAC2BB151CB62E
          4783970D3892EC15D28B69E856DC2947A571FE77146609CB28EE411C5DE35F41
          FAA9EC7914F9D6B9C14EA581DCC71272F90D14F66AD83FB9C24C8A942D498820
          03CB4E2AC9BF942182E20E262E52AEDDB1F0B1E44405D2349A70610BAD66B730
          5191FCFA46740B52D58C6F9575993B75256226987F47A15063EE756AB22207A7
          DF9D8EFC7E7252E41E3FC9480D0ADB5F3015F0B962D9E90FB58564854E4E6A41
          C917577350A10FD315EEE3576F5E60A623FCF5B803A70381170988561C82B3D9
          F3441CB6C05EBE40DCF350DC6BE2FF67FC2F819FA978831C6975000000004945
          4E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000001FC4944415478DA
          DD554B4B5B4114CE4FF127DC9F90A5CBAC1AE8C6D9545204B920C517C2C524E6
          52B1992E0CD1800CCD83882213154D40E4D2D6B61B619659DE6597B374F73967
          62AE4A4CDA3C84B40327B9999CC7CCF9CEF7DD586B2D197B6AF603667D2E9F21
          DA10474DE8903F6EF4843CFBA1EFF0E8FA61338B97DDFA59F4407982B686BB91
          C67091C3FD21A584C705C2DF785E47298544CA8354BAF70049F61EC273208B6C
          9CE2C35ACF069D5E6B0DD556F858A8E28F41E44CD7757D01E672DBE277F3290C
          0CE2BB25DB1F72A6765002EE330C75A78A6C41F8F15822EE60F28D98B280FD6A
          C360125A6C445D0EC6E5F4FA16DD65475103DC7CF70DC86E152267D7E39D31FD
          15F60FE0A206184251E604F3101810793D180CA030B3A5425867427D617915C7
          CDEF83C14BFB1C49F6168B4B8B089B71AB1C95C6D7BFA3304B18467107E2F427
          FE15A45FCBA6A3C8C9D52DF62A0D64760AC86473D83EA8A17C71838914291992
          10417A969954927F2903F8F93D8C5CA454EBB0F0E9EA8A1F5181348D265C9842
          EBE94F18A948762B17DD8212BB9E51D6156ED59588D9E59B0C42BC994B8D56E4
          E8F287D511FD40623A39258E923F18A9C176F10BC6023E932F59FDA1B690ACD0
          C9492D28F9D27A062AF0A0DBC2BEFCEAE7DF30D1113E3CBB82D501DF89042454
          1C82B3C9F3441C37C1666710771CE40FCEF1FF33FE1E243F9E6BAAA131BF0000
          000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA8640000007E4944415478DA
          63D85915CE808CC1C47F28C02D80A105433F760E563D380DFC8F0448D3499A44
          434303DC1E109B0209EAB88A683F22BB0319DCB871E33FC99A601E19604D6405
          C420D440B2C7FFE300A31A8641D2A04B0AA7AA25A0B44A2C462F6F48B2841480
          9E8148B6C4A769074E3C6AC9C05842D38827150FFF1C0F007AC728423A3F2235
          0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA8640000009D4944415478DA
          63D85915CE808CC1C47F28C02D80A105433F760E563D380DBC91E4FC1FD96AE2
          759226D1D0D0F01F196095003986B00EEAB88A683FA2BB030640E2246B420EE6
          01D44456400C420DB83C7EE3C68DFF2469408E4CCA34206728E4744D3D1B68AF
          6188260DBAA470AA5A028A01523072BA26C91252017AE146B2253E4D3BB062AA
          5802CB63F82C81A919DC96D025B8681EF1E4E0E19DE301318E43D2E9340FD400
          00000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000000B34944415478DA
          ED556D0E802008F580FDEF2EFD729DAA8EE2692CDA3054146D7D588B8D3685E7
          A307969A875E51DF1E7635638CF536B4D6FB4604710B4803738B6E9C625C7448
          14C473008ED45E90BA786C3E6003F3025000785980ABACBE2A511DAA50CA4410
          BE004A7C0D2854240B3A244483805C5FD881C540982802683F8A181A0470E3C1
          02B8E4AAEFC073A371CB849F4222895CDA049184CE46CEE15794BA4055249285
          F93FC907486AAD98E4B5377E0148A87E5026DC5C8D0000000049454E44AE4260
          82}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000000D64944415478DA
          D555CB09C3300CCD80B977931E420FA62904BA44D76837C80A9E4641252E8A2C
          C99F3A2515BC18593C3F5B969CEE359C3A8AF70756D327224AC4BFB8113E8E73
          0E748EBA2010C32536419C08B84D773097B503C06C13A03AE9009D8CB69CBDAB
          ACEC20FAEB132C88249A523E863D8B240C7AEFC5D1246968978883118AEF05DB
          C5B2881052285D645B8204938007E4631B05ECF35DEA697FC24F2ABC99C8F931
          43AA863520374BA45680379129C21F37FA66593EFDE71489A085CA4FF9D52225
          F8EA2454D0F28F2B5263D9227FD9F10BBA0A33A8F53EBFB30000000049454E44
          AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000000B54944415478DA
          ED55010E802008E497FDA59FF52B7F60E966217122AEB56AB9B1E9291C08222D
          F3445C8E0951DC81B4A80055052FB23E3C060DC66D84106293BECBACBD51EC57
          1B85F8E44005589EF937DC3172EF65247AD244643C203D9794D3112D45C8D2C4
          2EBB888729C83A695EF19042C9899C9BF99009BD46417341623060847DA1346E
          A9F07793F002EBC1DD24A86F598DB0FFE702CDB125BE1F43798749F82F89BAB4
          9BC4735D4324D2D3D173FF6374C90A8D8FA58A055409260000000049454E44AE
          426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000000724944415478DA
          63D85915CE808C1928140013216B3AFE63E7E03404AB24482B0C93A6938A1244
          3B808A1264F9912C4DE8BEA39D26FAF969386838FDEC36E971824D13D688C396
          B1A86303457E18CE314DB76C316A09D1189605702554922DC196BFD03131960D
          BC257409AED1243C209600008EC5F9A87C19D8BB0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000000864944415478DA
          63D85915CE808C192814208783D3C090351DFF41B8EFC486FFA4E9245D026617
          8A044C105912BF0EEAB88A2C3F92AC093978913D427D4DF4F3D370D070FAD9ED
          FFC834517102A3D135618D3C180601744D94D940B61F867B4CD32D5B8C5A4210
          C3923F2C71A2F3C9B2043D6F61CB6BB042939065036B095D826B34090F982500
          A0CE1F524478B6FA0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000000744944415478DA
          63D85915CE808C1928140013A79FDDFE8F9D83D3109C92216B3AFE8330E93AA9
          24017300CC11F4B09C2C3F92AC091433C8414B3B4DF4F3D370D1802B88712A26
          5A03727AC6A691721BC8F2C3708F69BA658B514B88C2B0720C5F5946B625C886
          E3C383DF12BA04D76812A6AB250012F5F9A8F49164140000000049454E44AE42
          6082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000000864944415478DA
          63D85915CE808C192814208783D3C090351DFF6198349DA44B9C7E76FB3F08A3
          4880044000D911F87550C75564F991244D2087C37C841CBCD4D7443F3F0D170D
          F88218ABE2BE131B30F209560DE88A89CA6024D940961F46424CD32D5B8C5A82
          17C3CA3058C244E7536409B261A02C835C77E0C283D312BA04D768121E104B00
          D8AB1F52015DFCBA0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D4948445200000019000000190806000001B3EEB5
          F5000000097048597300000EC300000EC301C76FA864000000F44944415478DA
          63D85915CE808CC1844FD38EFF20805B00430B867EEC1CAC7A0A661DF98F5512
          A4158443D674FCC7AA13AF53B04ABC7EFBEE3F56F7C2BCD8D0D080E96F900330
          24B0EA20CF55A46014CED91B4FFE07B4EEFC0F730FC82D20DCD6D6F61FA72698
          62644F207B84284DA020410E169C7E7AF0F4D5FF98DEBDFF61E9803601413F0D
          DB4EDE21CE1F1DABCEFC474F2744073132A09D065004D25603412781F0DC9D57
          A89B3C06A106BAA4709A5802CAC0F3803104CBC4F8628A644BD08B155CE90757
          19356A0946FE84E1C16DC9991B8FFFB7AD3C83527B612B2D71D56864E51350ED
          BFF5C4EDFFF9338FFC1FB9391E001A40B22F27D2A71B0000000049454E44AE42
          6082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000190000001908020000013C8C22
          A20000000674524E5300B9007A0057DF184425000000097048597300000EC300
          000EC301C76FA864000004074944415478DA8D556B505465187E7FB4915C4A42
          7220C942726892E832FAA368281A2282D80C06640473B7606D09BA6051C43430
          8E49F71FE13478940695C6D19CC92C02E18753CD544E362C4AC8AAC8C570AF67
          EF7BEEE7F47EEEBABB6C87E8CC3B67BEF37DCFF77CCF796F1FC8B2E2E5C4E1F6
          1A34F030A2BED7D4365E4E3E42736B1425FA118671A26C0F086474CD274C39D8
          F41D8904F084A2C02F676111CECD8A50F3ED9C9BEB31B786672D3E61DAC5E97B
          C74CD660141B1DE18E694FF7EE4E32162439C04B34234697912E64AF1DB9C1A8
          3B3081B2D1DA4D95A55FE7855178024EC59F50F55C25BECBCB9EF9F1E4F1F054
          D32B0D606760CC11FFA3E18D82A4B002D1E161C582DEFB2BF65615538F370F6D
          8BC721028F75048488C4CB2E0E173EBFF0EAAAB6E4280E113AEADCBC870F8946
          9BB031C47F7DEB53B668A2B859377FD1C95E7030B83C6E0DA2F25A9EAF7FC950
          D8DAB6E1BE0D1A9A864B732A921197A5282B1A0DC08890722BD4EAE35D1C3243
          830E667D707302FC6681D68FA3E74AB2C28B3223483E4EF230923328A8388597
          E4208F0812DEBB3A327377ADAB1DD5EA8E572E02451C11319CED36190BA9FC65
          40F547B51FCDD64541DBFB2FEAF68D471CA6DF67428E3D335BB68D143CF9556E
          0464D6C782AE473FE3F5E4BC4F32E38F8B6552F9BB2B2ECEEC64FFB233E7ACCC
          9825B8D51FA876D2B8F0F0D93FB3BB7601C3ADCCBE27DE9F4F0D0E3D5AB335AF
          A925F9D4C88BCD4678BA4CC5E939C7BE495B772FC80A5007E1D499C3FD940A08
          FAFAC0CBC38A4498A4A161A77AF8A0673F98DD909A063F2F6006AB83548D0458
          94648C312B922006481C252F2BBA18916684D641C3BBC3CD1D236FE07B792ECC
          83108B1F59585222C88229630F88563F7FCDC72F7885AB5EFE9DEFDF6FFCA1BA
          E7BCB16AA07849AEA040B4603B72DF60B10504AB5FC02EF3B797BFEAE1B122AE
          B8D810DA78A26EAF79E7DBBF17E57C98A6C28599895AE8B010C14284108A390F
          37EBE690E532CD627585D065FD8F7D316F689FD0A6B624AA7085B45C17C24784
          CCB8B8699ABDE4643151A61CCCA49D9470CE9EDB9B7E2DAE3EB9A9F0C0FAFCCF
          EE8C2DE73017FE91C54F3C321F2B84E6B08D62A54FDA582C764CBAC886DBEA13
          6ED97C93BABFD0B5F3DE88102E220429CEDB48BF88B5506778B6FCF9CEF7DA89
          D2071F4ACFCE4ECACA4A4A4909274EE7D20FEED40E8F56284AE9F64644161495
          3CA028779F3EFDD69B2DDDBBBBA09782A999CC8D9BFE571222D7C613DFE52B4A
          6E69F9DA356B57294A025E1C8343804FE707F0D3D8235AADCABDB01457EAE101
          B29FDA4F2E8E8E2EB00561F40C5047E1D060495DDD227FFD3717E9875F52E064
          60210045259076078C3BE00F1B7C3A50B19868792EE38E97352B5335AB3335AB
          338E1D39989494AC49CF40ABA87CE1DFE07F00D2CF2F11944C1CA90000000049
          454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000190000001908020000013C8C22
          A20000000674524E5300B9007A0057DF184425000000097048597300000EC300
          000EC301C76FA8640000041B4944415478DA8D956D6C144518C7EF834643208D
          8089D6444D44245124F1035F80549186102B8D69033505EC359192DA8A4DB168
          439A264651839A0844DB5A4D1331C6C444A38596228A8A08C2872B56A0A52FF7
          D27BBFBDDBBDDBDB79DB3DFFBB7BDE7A754BBCCC5D6667FFF39B67E6F93F739E
          D1EE9DA5E6C9521190E9D1608BF9802FE786C7D35B7C70644E2F96E3532962F6
          7A7B7B73AA08C7C8BFDE32DDC8123DA18A90C2EA4F541747E32AF767E88D24B9
          1AD32A76DF51C6C46A1985E3D765D9A222CFF4B4262259B67778477148CAF3B0
          C266D3662077BDBCC41CC28AD312B91627CE4444D8F6C91F361B2D10B642AD7F
          EB7C5615C9349B8F9199A0E6B6A26E149830B06E969A4B779E6C3934D6E11619
          D7152AA0C00E23591E928B211D9F3CB0EA9D158E0E0A9CDBBCC2FC19362391C9
          14B996D0561D5EBEE3BBF5EBDEBFCFD185153E97A63753F4C0E75774DDA04CCF
          6B42C989B4CC13128B2668284ACA0EA9E9C3DFB131D5147109A214C3632842E6
          425A99AEBAEB67352FE42C97322C9E6291380D5AA29BFEBCFBA1BB6C56E80611
          86CA74850849E3AF8FB6A32D14419163BA4C442ACF6339860DBDF67DCFB13F5B
          CB4460648A8AE2A160B4F5DB5D5D17373B2230E0A36896E154E11EE416A3CF0C
          6DE89EA8754460442C85756CE446D2DCF64B17AAAB06572F6BB8BD288AE67850
          A6C8CC9444AF27B589B866BFB8F3B9DB1C52502966A65028A00808D1616E59E1
          A9348B256938462B9E1E360D657F901CDB533877FCDAC94167D9E661E73081D1
          2C0C5EFC83210B4594EAC88C6266C64C1F320305325326020696459D242D0C8C
          1B086BF06E99E856B9338C023CCD7503B6A6C2D0B8AE5AE6867B654D97343319
          0995FF2F16D70B2873C2CDFAB02802A9F2ECFC6663DFA3F71FAADC7EBC7ECD1B
          0F550F6C7AFE4C6DFBC81EEFD775B7622116CCB45BC6A2FCB7053214D2FD5F76
          BEED6B3D36D95935B0CE9D85584A73922A77654DA7A9ADDEFD55ED07D7DBDEF5
          EF5A7970A90B4BD644D3D0947770C2DB3F8EC26EEEF32D6CFD3EDC6788A5DB57
          7778AEE1E078CD9EB18DDBBE58FBD4676BEEDEB7A48C85589A8626BD03579BFB
          C783327361F5F94A9EBCF795A54F7EBA7AED91CA927DCB58D1ACB3AF9934C5CC
          574F5CC165D13174B96DF072CBC7979A8F5E6C3C72A1EECDF3353DBF6CE93AB7
          69FF8FEBF79D7DDCFBC3238D630FD68F566E1F59B9EDD4F2AD274D16CA6E364D
          7199C3F4288BBF121A288661086130AE13AAC375B0268C877B03DEC3D501FBE1
          F680D561D3F928C11D0207BA5F207B3FBA0410BC0C505EB34039B31070959920
          C904E1D106A1E39FD7166535BEF71B43723DBDB80D73160811016497603C45ED
          E2B323426736B438EBD99E5FAD8844E96FA104420308A51EB2223241416D3A90
          5F9455D5716E43FB4F4FBC78F6B117CE3CDC70FA81BAD17B6A46566C3D55B165
          1873166B98F837D889AC272F6C30760000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000190000001908020000013C8C22
          A20000000674524E5300B9007A0057DF184425000000097048597300000EC300
          000EC301C76FA864000004164944415478DA8D946D6C144518C7FB41A3219046
          C0446AA22622922892F8812F40AA48438895C6B4819A02F69A48496DC5A658B4
          21CD254651839A0844DB5A4D1331C6C444A3859622828A08C2872B56A0A52FF7
          D27BBFBDDBDDBBDB79D9DDF33FBB9BDB5CBD122F739BD9D9FFFCE69979FEF354
          8CF6EC2AB60A95EA01991E0BB68A17F1AFF0A6D2CC7971656E2F96E55329227A
          5EAF176AD1DCAFCC30556224727A48610D276B9CD1788EFB33F456925C8F6995
          7BEE29616AC4C8283C96A4813059B8AC23CC3323ADE91195ED1BDEE90C49791E
          56D86C5A4CB9EFB52562082B4E4BE4469CB8131161FBE77F2142AC80275610F8
          86772FE2259966F3313213D4CAAD689805A69B5857A562E9AE53AD87C73ACB45
          C60D85EA5060871195876427A413930757BFBFC2D54181739B57983FC3662432
          99223712DAEA23CB77FEB861FD470FBABAB0C2E7D2F4768A1EFCEA9A61989419
          794D57B27A5AE60989451334142D3DA4E64FFE8408DB51B25C8228C522711A8A
          90B99056A2ABE9FE3597D765954B1916B744414B74DB9F2F7FE86536AB1B26D1
          CD1C3314A24B1A7F6BB4036DA1088A2C3364A2A7F23C9665D8D09B3FF51EFFBB
          AD440446C651388782D1B61F76775FDEE28AC0808FA22AC3A9C23DC82D469F1F
          DAD83351E78AC088580AEBD8C8ADA4D8F6AB976AAA07D72C6BBCDB1145B33C28
          5364664AA23793DA445CB33FDCFBE25D2E29A8389929140A9C9B8418D99C2E2B
          1CB701E60CC768E573C3C250F60FC971BC5FE145728AFD655B86DDC30446B330
          B6FD80B14D5822A2D44066145528903E1B83CC948880512D4CD28A06C60D8435
          78B74474A7DC9966019EE686095B53DDD4B891B3CC0DF7CA9A21692219891CFF
          5F2C6E1470CD0917F7C3A2E84855C5AEEF37F53DF1D0E1AA1D271AD6BEFD68CD
          C0E697CED6758CECF57C577F271662C14CBB652CCA7F5B2043213DF04DD77BBE
          B6E3935DD503EBCBB3104B714E32C7CBB2A6D3D456EFF9B6EEE39BED1FF877AF
          3CB4B40C4BD6F4E6A129CFE084A77F1C17BBA5CFB7B0F5FB50CF104B8FAFFEC8
          5CE3A1F1DABD639BB67FBDEED92FD7DEBF7F49090BB1340F4D7A06AEB7F48F07
          655686D5E72B7A72D5EB4B9FF962CDBAA35545FB96B0A2AABBAF9934C5CC374E
          5E43B1E81CBADA3E78B5F5B32B2DC72E371DBD54FFCEC5DADEDFB6765FD87CE0
          970DFBCF3DE5F9F9F1A6B1471A46AB768CACDC7E7AF9B65382856B379BA628E6
          303DAEC53F090D14D33475DD64DC20D480EB604D180F7503DE43E980FD503D50
          875040E6A30435040E2C5F40F67D7A45809800C1D102941520F401C2D306A163
          83FCF3DAA2ACA60FFFB041A886986083EC6B9794040BA0705CB06CD06C6871D6
          0BBDBFDBA06C5EB070C36D10EA6B3C49ED885065F114A0A0361DC82FCAAAEEBC
          B0B1E3FCD3AF9C7BF2E5B38F359E79B87EF481DA9115DB4E576E1DC69CC51A26
          FE0BCE74B2FD1BAF5F6B0000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000190000001908020000013C8C22
          A20000000674524E5300B9007A0057DF184425000000097048597300000EC300
          000EC301C76FA864000004084944415478DA8D546D6C144518EE0F8D86401A01
          13AD899A8848A248E20FFE00A9220D21561AD3066A0AD86B2225B5159B62D186
          344D8CA206341188B6B59A26628C8989060AAD45141511841F57AC400B6DAF77
          BDCFBDFDBCBBDD99D9BDE399DDF5365BAFC4CB7B93D999679E79E77D9FF72D1B
          E9DA5EB4328D98B30A39126EE61FFC5FD6A3A8A6FBE1C1BC5922C326D3069FF5
          F4F400CDCDDBA5565E33AC54D68CA8B4EE7895BB9ACCB2904C6E08C6D5845EBE
          F31E1FA74321880CE3FC6B5D448E5A926EC634BA7B689BBB24E65854A5D31277
          E4BED717F125DC784B34AE250DEF203C6CFDFC2F4961CE25B35183D3D7BD773E
          95A6CED254582F75A3952F50338F7B35C2AFEE38D57C60B4BD9467CC52890904
          5E18D35844715D3A36B16FC507CB3C1C1088DB9C4A43329D128D89B4712DA5AF
          38B874DB89B56B3E7AC8C345553623919B69B2EFAB2B5AD69455264854CD9878
          424AA4F11489C40D5F901A3FF913201E40C97D91633311DD87ABEAFC15888440
          308A324B08742E4666A3FACD50AE74D04B3CD6B4F28699CF524B354C51676F8F
          B4C1E68380C8504B31CC748E2532140F7AEB64F7D1BF5B7C2070C82EC20D0A56
          5B7ED8D17971A30702077414D728A20AF520B7587D61705DD7788D070247CC46
          D861336E08FCD9AF5DA8AA1C58B9A4FE6E1714CFB0B042909949915C17F4F1A4
          EE6CDCFBD25D1E5358753393CD998AC6449966B2A6A2B2B41DB66882943F3FC4
          05E5FC0A85826CEF01A4213F3CA404B664E390174C35C344242EED32390988C4
          0C1F48FE7703209E99149F43A93E10BC49A6692CC94110422CC1EF428E7DA03B
          E52E9F2F40D3CCCA43D6C4CCEBCCCADAE2867A15DD12759E8C5496FD2F2E6615
          50E606E3F561B3984855D9F6EFD7F73EF9F0818AADC7EA56BDF35855FF8697CF
          D4B40DEF0A7C577B272EF882938EC936CB7F6D562680EEFDA6E3FD60CBD1898E
          CAFE35A5B9E04BF18C906525B96E49C441EFFCB6E6E3EBAD1F86762CDFBFB804
          97A29B8D83938181F140DF180ABBA93738DFFA82E867F0A52B587B70A67EFF58
          F5AED1F55BBE5EFDDC97ABEEDFB3C8C7055F1A072702FD579BFAC6C20A2DC1D5
          1B2C6AF2C137163FFBC5CAD5872A8AF2F571C535EF5D5312C1C9378F5F41B368
          1FBCDC3A70B9F9B34B4D472E361CBA50FBEEF9EAEEDF36759EDBB0F7E7B57BCE
          3E1DF8E98986D147EB462AB60E2FDF727AE9E6539C0B65372D113473881E65F1
          4F4A070BD48FC68302802EA13AC156784EB730AA9A292B4C94B8D4D18A30866D
          2D976E20BB3FBD84C20011BA11889C160516A73FC98A3B018B3386E6F405B91A
          0EFF0122A78F0BA28F0B8B698937C722179C9A8E2CCCF562F7EF0069761D25ED
          87145BA720B1A4C0BB6C91CBB105B92ADBCFAD6BFBE59957CF3EF5CA99C7EB7F
          7CA476E481EAE1659B4F976F1AC299850C076F03F646A87C41BAC83300000000
          49454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000190000001908020000013C8C22
          A20000000674524E5300B9007A0057DF184425000000097048597300000EC300
          000EC301C76FA8640000042E4944415478DA8D555D6C145514DE078D86401A01
          13AD899A8848A248E2032F40AA48438895C6B4819A02769B48496DC5A658B421
          CD264651839A0844DB5A4D1331C6C444A385D6228A8A08C2C3162BB0A5DD6E77
          BBFFBBB333B33B73FFD77377C61DB64E899BBBC99D33DFFDEEB9E77EE71BCF58
          EFCEF2F0E898CDA9F868B84D3EC09FF1A292A3F683037366893C9DCA2039F3F9
          7C06E21E8FEFA6B7840B1DF154814534D278A2D68E260B3494C3D7D3E84AC2AC
          DA7D470527ACD7F22C9122A1085AB8AD8D3008574C16D3C9DE911D76286BD0A8
          46828A5C72D7CB4B6408769CCEA2AB49E42C840C3B3EF95366E8F1253324348F
          247DE35BE70A26CFE62844A743A6DB8E5C140913B0AF8EE5D6DD27DB0E8D77B9
          6546B9861920E084319D46543BA5E38103ABDE59E1E00001759BD748284766B2
          2890415753E6AAC3CB777CB77EDDFBF739B8A84667157C23830F7C7E59882263
          02115130584EA31985C6532412C315456AF9F00F4A05423C6F7055A3D651C331
          140C5716B3B6E717134005AEA8349525B1040E4771700E0582867BD15D0ECBB8
          404C1408D710CB9AF4F5B14E180B4180C813AE22963168224FE040AF7DDF77EC
          AFF60A1070E46C845D1488B67FBBABE7C26607041CA0A3B84EA0AAA01EB85B88
          3E33BCA177B2DE010147AC8428950D5D4F9B107DE97C6DCDD0EA654DB7DBA078
          9E86550C373395C5D7D2E664D2B45EDCF9DC6D0E5358B36FA6582C725E244480
          B8F5BC2C583243A3095CF5F4881494F5134258B5B6463A4BACBA2FDB3CE21493
          7381898D83A64AA649348E418415204A8B08897F69682C418006E615208C4105
          5CD319A8369126F3313C1B41A0DD0AD0ADEE0EC4049AA65C80AC311326E58592
          B841BD2AF482292F2355A0FF8B8B4275400A54F6478985C15579767EB3B1FFD1
          FB0F556F3FDEB8E68D876A07373D7FBABE73748FF7EB865B71412EB0D21AB912
          CB7FC75C4E6A7EFF97DD6FFBDB8F05BA6B06D7B973412EE535E90275E59A56B0
          85DEFD55FD07D73ADE0DED5A7970A90B976AB296E129EFD0A47760021ABBB5DF
          BF700CF8C1CF20975E7FC3E1D9A68313757BC6376EFB62ED539FADB97BDF920A
          2EC8A56538E01DBCD23A301156890B57BFBFACC97B5F59FAE4A7ABD71EA92ECB
          B7822BAE3BE79A5130AC7CF5C465308BAEE14B1D4397DA3EBED87AF442F391F3
          0D6F9EABEBFB754BCFD94DFB7F5ABFEFCCE3DE1F1F691E7FB071AC7AFBE8CA6D
          A7966F3D29B9A0ED820A063307D1435BFC9D3281058452321EE97F205E1373C3
          04DF60A0BD9C4AB30A058D82026349321F971E020A743790BD1F5D04FD0311F8
          1326F23361184C9ABD06447292CAC89E01278AC4314CC0FE17E56A7EEF77B042
          49848559FAE4E879566E3EF0B3784A52405B589199B9C5B99EEDFB8D80639632
          B288545DFA665A910D0A44D0EA919B886ECC9A8B72D5749DDDD0F9F3132F9E79
          EC85D30F37FDF040C3D83D75A32BB69EAADA32026B161BB0F01F714EAAF43BBE
          33530000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000190000001908020000013C8C22
          A20000000674524E5300C300C300C351972E89000000097048597300000EC300
          000EC301C76FA864000004184944415478DA8D555D6C145518ED834643208D80
          89D6444D44245124F181172055A421C44A63DA604D01BB4DA4A4B662532C4A48
          D3C4286A501381685BAB6922C6989868B4D0524411114178D862055AFAB3DDED
          FEEFCECECCCECEFD993BEBB9B393DD6EDD1227773777EE9E7BEE77BFEF9C6FCB
          CECF7BCA746ACDAAF4A8BF59BEC84F59774261EE4B01569845D27C2241E4ACBB
          BB3B6D58D830EF57266C9D88986105345677A2CA5D8D1ADC97A237E3E45AC42C
          DF755711A749444AE360990D9285C7BAC00C138A698574B6677087BB94CCF0A0
          C6A61512528C7B5E5B229770E264925C8FCA251785085B3FFF4B46E80C9C20E9
          EBDEBDA01B565C61589AF29BA54E1476965936CED5A93CBAE364F3A191F65291
          71A1510B08DC30A4F380EA86747C7CFFAAF757147040206F731AF3A5D854928C
          27C8F598B9EAF0F21D3FAE5FF7D103055C50E3330ABD95A0FBBFBA2A844D99C8
          989696B61495C7922C1CA3817071921A3FF913204382640E630979A94088CC04
          CC225C55E76F46C652759E4CB1688285A2D4EF806EF932A5935EE2B296B08965
          1B4C68C44A9AFCADE1368C852020D24CA8C44A647824CD70A1377FEA3AF6774B
          11081C2917E12605396BF96167E7A5CD051038A0A3B0CE9055A807B505E8B981
          0D07C76A0A2070841C84933672336E02F4EAC5AACAFED5CBEAEF7441E134F7AB
          14959948D21B71732C2A411877BF704781C9AFB995C966B39CDB8408885BD538
          DC1089D36084963F3B2805957B501C241AC5C9290BC5C94D966D1E2C24133479
          ED61383404222C02512AF2889853995CF98A403009240B9FC49D68E6248D09ED
          16816E573BDBCE42D35CD89035B56C930BC31137D4AB9A2269CA62C40CFEBFB8
          B8C8C2E6844B7F382C164A55F6E2F71B7B1E7FF050C5F6E3756BDE7EA4AA6FD3
          4B676ADA86767BBEABBD1D1762C1CEDC48392CFF1DB3298A62EDFBA6E33D6FCB
          B1F18ECABE75A5B9104B7E4FDCE025B926159AABFDAE6F6B3EBED1FA816FE7CA
          034B4B70A9A6D53830E1E91FF3F48EC2D84D3DDE85A3D78B7E86580E7A6B0FCF
          D41F18ADDE3DB271DBD76B9FF972CDBD7B9714712196C681714FDFB5A6DE51BF
          CA4A70F578F39ABCFFF5A54F7FB17AED918ABC7C8BB8C27AE15E530AC5CE374E
          5C45B3681FB8D2DA7FA5F9B3CB4D472F351CB958FBCE85EAAEF35B3ACF6DDAF7
          CBFABD679FF4FCFC58C3C8C375C315DB87566E3BB57CEB49C905DB4D2B14CD1C
          A2872DFE899960B16DDBB26CC605A102AA43D380F0D037A03DB40EC80FDD037D
          08329D0B13F41028B07403D9F3E96549C484E313F9ADA7A55BD0CA408449D4E9
          557922DF9CB92857C3877F8088384E4967240B2292FF5488C8711E22CA9B0844
          D381C5B99EEFFA9DCCB31C1C8E88F2AF2082D531F1076544D37E737236B32857
          65FBB90D6DBF3EF5CAD9275E3EF368FDE9876A87EFAB1E5AB1F554F99641EC59
          6C60E3BFA57C3A24190522260000000049454E44AE426082}
      end
      item
        ImageClass = 'TdxPNGImage'
        Image.Data = {
          89504E470D0A1A0A0000000D49484452000000190000001908020000013C8C22
          A20000000674524E5300C800BF00E747AF6A7D000000097048597300000EC300
          000EC301C76FA8640000020C4944415478DA6338B1FF391C3100F1CF5F7FBE3F
          8A86726E3D78FBE7CF1F2807451982F5E9E95E0C317416103DB9BAE6D3C3C308
          D117AFBFECAB9282988EAE16BB0958846E6F6C850AFDFFFFFFCBD79F7FBF1F7F
          B4281021F4FFD383E37D1E088D4011528CC7E7347CEAFE2381173757FC7CBCE9
          DBE5755797166051F7FEE3F7A75737FDFD76E8C7A3D83B333C719AF7F0D9C7CE
          44EDD32BF2815C78A06151F707097CFBF68D327FD04CD18DA51117E6BAE10BB6
          77D71A9F1FE8FEF3E008BAA2DF7FFE7EFBFEEBE3E71FEF2E577EBD13FFE95A15
          16EB80D26FDE7FBBBEABECFBFDE40F972B3FBDBC8745D1AB775F57753ADF9815
          727486E7E767371CC373B1287AF2E25394B3C4BE2E9F8F2F1F00B9D815DD7DF4
          FEC6BD37702E7645BF7FFF86C70C908D5DD1C0460B1968E0CCFAFC64FDF37DE5
          1F2E6DF9FFF9E9FB4B6B2ECC4F2760162461FDF9F3F717B088FBF1FBCBB75F9F
          BEFCF8F078D7BB2BB57FBF1DF97637E7EDA9DCEB8B93AF2CC9FBFEE13961B37E
          FCFCFDF5FBAFCF5F7F7EF8F4E3E995F5CF4F97034B9FAF77E2BE3F8CFA78A5FA
          EE2CEFAF4FAF10E547506AFFF0FDF5BBAFD70F2FBDBAADEAE2F6094F4E867EBD
          1FFDF642C5DDB9815F5FDF474E2A84CD7AFEFAF393979F5AD3F57E1E9FF2F3E4
          C493AD8EEBB2D5DE3DBA0229384833EBC1D30FF71EBFBFFDF0DD8D7B6FD16449
          36EBE6FDB7B8A2122D3B10300BA8143F6A9BBE6548A57B0038AFDFD64EFA145C
          0000000049454E44AE426082}
      end
      item
        Image.Data = {
          FA090000424DFA09000000000000360000002800000019000000190000000100
          200000000000C409000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000002000000090000000E0000000F0000000F00000010000000100000
          001100000011000000100000000B000000030000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000087C5345C0AD725EFFAC725DFFAC715DFFAC6F5BFFAB70
          5CFFAB705CFFAB6E5CFFAB6E5AFF7A4E41C30000000B00000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000BAF7462FFFDFBF9FFFBF6F2FFFBF5F2FFFAF5
          F1FFFBF4EFFFF9F3EEFFF9F2EEFFFAF2ECFFAC715DFF0000000F000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000BB17964FFFDFBFAFFF7EEE7FFF8ED
          E7FFF7EDE7FFF7EDE6FFF6ECE5FFF6ECE5FFFAF2EEFFAE7260FF010101200101
          01100101010B0000000300000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000BB37C69FFFDFCFBFFF8EF
          E8FFF7EEE8FFF7EEE8FFF8EEE7FFF7EEE7FFF7ECE6FFFAF3EFFFB07863FFC19D
          92FFB57D6AFF815A4EC30101010B000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000AB57F6CFFFEFC
          FBFFF9F0EAFFF8F0EAFFF8EFE9FFF8EFE8FFF8EEE9FFF8EEE7FFFBF5F1FFB27A
          66FFEBE6E2FFFAF3EDFFB6806DFF0101010F0000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000009B982
          70FFFEFDFCFFF9F2EDFFF9F2EDFFF9F0EBFFF9F0EAFFF8F0EAFFF8F0E9FFFBF6
          F3FFB37D6AFFE9E1DAFFFAF3EFFFB88170FF0101011000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0008BB8775FFFEFDFDFFFAF3EFFFFAF4EEFFFAF3EEFFFAF1ECFFF9F1EBFFF9F0
          EBFFFCF8F5FFB6806DFFEAE1DBFFFAF4F0FFB98673FF0101010F000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000007BF8B78FFFEFEFDFFFBF5F1FFFBF5F0FFFBF4F0FFFAF3EFFFFAF3
          EFFFF9F3EDFFFCF9F7FFBA8471FFECE4DDFFFBF5F2FFBB8876FF0101010E0000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000007C18E7EFFFEFEFDFFFAF5F3FFFBF6F2FFFBF5F1FFFBF5
          F0FFFBF5F0FFFAF4EFFFFDFAF8FFBC8978FFEDE7E0FFFBF6F4FFBC8B7AFF0101
          010D000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000006C49382FFFEFEFEFFFBF6F4FFFBF6F4FFFCF6
          F3FFFCF6F3FFFCF4F2FFFBF5F1FFFDFBF9FFBF8C7CFFEFE8E3FFFCF8F5FFBF8E
          7CFF0101010D0000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000005C49785FFFFFEFEFFFEFEFEFFFEFE
          FEFFFEFEFEFFFEFEFDFFFEFDFDFFFEFDFDFFFEFDFCFFC2907FFFF0EBE6FFFCF9
          F7FFC29180FF0101010C00000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000003967265C0C89988FFC998
          87FFC79887FFC59786FFC79785FFC79784FFC59684FFC59683FFCDA79AFFF4EF
          EAFFFDFAF8FFC49686FF0101010B000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000001000000030000
          00040000000BD8BBB0FFF8F8F8FFF5F0EFFFF5F0EFFFF5EFEDFFF5EFEDFFF7F0
          EEFFFAF4F1FFFDFBF9FFC7998AFF0000000A0000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000005CCA392FFFFFEFEFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
          FDFFFEFDFDFFFEFDFDFFFEFDFCFFCA9D8DFF0000000900000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000039A7B6FC0CEA495FFCFA494FFCDA494FFCCA3
          93FFCDA392FFCDA391FFCCA291FFCCA290FF97776BC200000006000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000000000000000000000000000000000000000000000000000000}
      end>
  end
  object rtf: TfrxRTFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    PictureType = gpPNG
    OpenAfterExport = True
    Wysiwyg = True
    Creator = 'Fast Screen'
    SuppressPageHeadersFooters = False
    HeaderFooterMode = hfText
    AutoSize = False
    Left = 620
    Top = 356
  end
  object CSV: TfrxCSVExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Separator = ';'
    OEMCodepage = False
    UTF8 = False
    OpenAfterExport = True
    NoSysSymbols = True
    ForcedQuotes = False
    Left = 580
    Top = 348
  end
  object txt: TfrxSimpleTextExport
    UseFileCache = False
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = True
    PageBreaks = False
    Frames = True
    EmptyLines = False
    OEMCodepage = False
    UTF8 = False
    OpenAfterExport = True
    DeleteEmptyColumns = True
    Left = 548
    Top = 348
  end
  object xml: TfrxXMLExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    ExportStyles = False
    ExportPageBreaks = False
    OpenExcelAfterExport = True
    Wysiwyg = False
    Background = True
    Creator = 'FastReport'
    EmptyLines = False
    SuppressPageHeadersFooters = True
    RowsCount = 0
    Split = ssRPages
    Left = 508
    Top = 348
  end
  object jpg: TfrxJPEGExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    Left = 460
    Top = 348
  end
  object dbf: TfrxDBFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    OEMCodepage = False
    Left = 428
    Top = 356
  end
  object qryExporta: TFDQuery
    Connection = dm.cnn
    SQL.Strings = (
      'select r.i_fs_relatorio, r.nome, r.relatorio, r.tipo_padrao,'
      
        '       p.i_fs_relatorio_parametro, p.nome nom_param, p.descricao' +
        ', p.tipo, p.comentario, p.obrigatorio,'
      
        '       p.valor_padrao, p.sql_campo, p.sql_chave, p.sql_descricao' +
        ', p.filtro, p.posicao_x,'
      '       p.posicao_y, p.largura, p.altura, p.colunas, p.ordem'
      '  from fs_relatorio r left join fs_relatorio_parametro p'
      '    on r.i_fs_relatorio = p.i_fs_relatorio'
      ' where r.i_fs_relatorio = :guid')
    Left = 244
    Top = 308
    ParamData = <
      item
        Name = 'GUID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object FDStanStorageBinLink1: TFDStanStorageBinLink
    Left = 332
    Top = 276
  end
  object qryAbrir: TFDQuery
    Connection = dm.cnn
    Left = 180
    Top = 308
  end
  object qryCategoria: TFDQuery
    Connection = dm.cnn
    SQL.Strings = (
      'select i_fs_relatorio_categoria, fs_relatorio_categoria'
      'from fs_relatorio_categoria'
      'order by 2')
    Left = 856
    Top = 88
  end
  object dsCategoria: TDataSource
    DataSet = qryCategoria
    Left = 944
    Top = 96
  end
end
