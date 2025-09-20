object dm: Tdm
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 404
  Width = 547
  object fb: TFDPhysFBDriverLink
    DriverID = 'fb'
    Left = 104
    Top = 152
  end
  object cnn: TFDConnection
    Params.Strings = (
      'DriverID=fb'
      'User_Name=sysdba'
      'Password=masterkey')
    LoginPrompt = False
    Left = 104
    Top = 72
  end
  object pg: TFDPhysPgDriverLink
    Left = 160
    Top = 152
  end
  object my: TFDPhysMySQLDriverLink
    Left = 208
    Top = 152
  end
  object ms: TFDPhysMSSQLDriverLink
    Left = 256
    Top = 152
  end
  object ora: TFDPhysOracleDriverLink
    VendorLib = 
      'C:\Users\rwp10\Downloads\instantclient-basic-windows.x64-19.6.0.' +
      '0.0dbru\instantclient_19_6\oci.dll'
    Left = 296
    Top = 152
  end
  object cur: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 344
    Top = 152
  end
  object dbLicenca: TFDConnection
    Params.Strings = (
      'Database=u195927134_licen'
      'Server=213.190.6.85'
      'User_Name=u195927134_licen'
      'Password=7531590'
      'CharacterSet=utf8mb4'
      'DriverID=MySQL')
    LoginPrompt = False
    Left = 304
    Top = 72
  end
  object qryLicenca: TFDQuery
    Connection = dbLicenca
    SQL.Strings = (
      
        'call sp_rel_conexao(:p_licenca, :p_tipo_banco, :p_usuario, :p_se' +
        'nha, :p_servidor, :p_porta, :p_banco)')
    Left = 368
    Top = 80
    ParamData = <
      item
        Name = 'P_LICENCA'
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'P_TIPO_BANCO'
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'P_USUARIO'
        ParamType = ptInput
      end
      item
        Name = 'P_SENHA'
        ParamType = ptInput
      end
      item
        Name = 'P_SERVIDOR'
        ParamType = ptInput
      end
      item
        Name = 'P_PORTA'
        ParamType = ptInput
      end
      item
        Name = 'P_BANCO'
        ParamType = ptInput
      end>
  end
  object UniConnection1: TUniConnection
    Left = 152
    Top = 264
  end
  object frxUniDACComponents1: TfrxUniDACComponents
    Left = 376
    Top = 264
  end
end
