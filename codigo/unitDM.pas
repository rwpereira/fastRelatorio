unit unitDM;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Phys.FBDef, StrUtils, Graphics, Windows, Forms,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.FB, FireDAC.VCLUI.Wait, FireDAC.Comp.Client,
  FireDAC.Phys.IBBase, Dialogs, Data.DB, FireDAC.Phys.PG, FireDAC.Phys.PGDef,
  dxSkinsCore, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, cxClasses, cxLookAndFeels, dxSkinsForm,
  dxSkinOffice2007Blue, dxSkinOffice2010Blue, FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef, IniFiles, FireDAC.Phys.MSSQLDef, FireDAC.Phys.ODBCBase,
  FireDAC.Phys.MSSQL, FireDAC.Phys.ODBC, FireDAC.Phys.ODBCDef,
  FireDAC.Phys.OracleDef, FireDAC.Phys.Oracle, FireDAC.Comp.UI,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt,
  FireDAC.Comp.DataSet, DBAccess, Uni, frxClass, frxDACComponents,
  frxUniDACComponents;

type
  Tdm = class(TDataModule)
    fb: TFDPhysFBDriverLink;
    cnn: TFDConnection;
    pg: TFDPhysPgDriverLink;
    my: TFDPhysMySQLDriverLink;
    ms: TFDPhysMSSQLDriverLink;
    ora: TFDPhysOracleDriverLink;
    cur: TFDGUIxWaitCursor;
    dbLicenca: TFDConnection;
    qryLicenca: TFDQuery;
    UniConnection1: TUniConnection;
    frxUniDACComponents1: TfrxUniDACComponents;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    Arq: TIniFile;
    FListaCampos: TStringList;
    ultima_variavel_adicionada: string;
    TipoBanco: string;
    schema: string;
    function SqlEhValido(vSql: string): boolean;
    function GerarGuid: string;
    function BuscaNomeTabela(sql: string): string;
    function RetiraCaracter(sql: string): string;
    function formataNome(texto: string): string;
    function IncluirTag(sql: string): string;
    function CorParaHexa(Cor: TColor): string;
    function Conectar(Servidor, Banco, Usuario, Senha, Porta, TipoBanco:string): boolean;
    procedure AtualizaQtdRelatorio;
  end;

var
  dm: Tdm;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses unitPrincipal;

{$R *.dfm}

procedure Tdm.AtualizaQtdRelatorio;
var
  q: TFDQuery;
begin
  try
    q:= TFDQuery.Create(nil);
    q.Connection := dm.cnn;
    q.SQL.Text := 'select count(*) as qtd from ' + dm.schema + 'fs_relatorio';
    q.Open;
    formPrincipal.status.panels[3].Text := q.Fields[0].AsString;
    q.Close;
    FreeAndNil(q);
    dm.cnn.Close;
  except on e:exception do
    begin
      ShowMessage('Erro:' + e.Message);
      exit;
    end;

  end;
end;

function Tdm.BuscaNomeTabela(sql: string): string;
var
  x: integer;
  c, sql_novo, palavra: string;
  pAberto: integer;
  inicioFrom: integer;
  tabela: string;
  jaTeveCaracter: boolean;
begin
  pAberto :=0;
  inicioFrom := -1;
  palavra := '';
  sql_novo := '';
  jaTeveCaracter:= false;
  sql := RetiraCaracter(sql);

  for x:=1 to Length(sql) do
    begin
      c := sql[x];
      if ((c<>' ') and (inicioFrom<>-1)) then jaTeveCaracter := true;

//      if (c=#$D) then
//         c:=' ';
//      if (c=#$A) then
//         c:=' ';
      if (c=#13) then palavra:='';
      sql_novo := sql_novo + c;
      if (c='(') then pAberto := pAberto+1;
      if (c=')') then pAberto := pAberto-1;
      palavra := palavra + c;
      if (c = ' ') then
        begin
          if ((inicioFrom <> -1) and jaTeveCaracter) then
            begin
              tabela := MidStr(sql, inicioFrom, x-inicioFrom);
              break;
            end
          else
            begin
              if ((UpperCase(trim(palavra)) = 'FROM') AND (pAberto = 0)) then InicioFrom:=x;
              palavra := '';
            end;
        end;
    end;

  Result := trim(tabela);

end;

function Tdm.Conectar(Servidor, Banco, Usuario, Senha, Porta, TipoBanco:string): boolean;
begin
  try
    cnn.Close;
    cnn.Params.Clear;

    cnn.Params.Add('Server='    + Servidor);
    dm.cnn.Params.Add('Database='  + Banco);
    dm.cnn.Params.Add('User_Name=' + Usuario);
    dm.cnn.Params.Add('Password='  + Senha);
    dm.cnn.Params.Add('Port='  + Porta);


    if (TipoBanco = 'PostgreSQL') then dm.cnn.Params.Add('DriverID=PG')    else
    if (TipoBanco = 'Firebird')   then dm.cnn.Params.Add('DriverID=fb')    else
    if (TipoBanco = 'SQL Server') then dm.cnn.Params.Add('DriverID=MSSQL') else
    if (TipoBanco = 'Oracle')     then dm.cnn.Params.Add('DriverID=Ora')
    else dm.cnn.Params.Add('DriverID=' + TipoBanco);
    if TipoBanco = 'PostgreSQL' then dm.schema := 'fs.';
    

    Result := true;
  except on e:exception do
    begin
      Result := false;
      MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0);
      exit;
    end;

  end;
end;

function Tdm.CorParaHexa(Cor: TColor): string;
begin
  Result := '#' + IntToHex(GetRValue(Cor), 2 ) + IntToHex(GetGValue(Cor ),2) + IntToHex( GetBValue(Cor ),2);
end;

procedure Tdm.DataModuleCreate(Sender: TObject);
begin
  try
    Arq := TIniFile.Create(ExtractFilePath(Application.ExeName) + '/FastRelatorio.ini');
    schema := '';
//    cnn.Open;
  except on e:exception do
    begin
       MessageDlg('Erro: ' + e.Message, mtError, [mbOK], 0);
       exit;
    end;
  end;
end;

function Tdm.formataNome(texto: string): string;
var
  t1 : string;
begin
  texto := UpperCase(texto) ;

  if (LeftStr(texto, 2)= 'V_') then texto := MidStr(texto, 3, Length(texto)-2);

  if Pos('I_', texto)>0 then
    begin
      t1 := LowerCase(StringReplace(texto, 'I_', '', [rfReplaceAll]));
      Result := 'Cod ' + UpperCase (LeftStr(t1, 1))  + MidStr(t1, 2, Length(t1)-1);
    end
  else if Pos('_', texto) > 0 then
    begin
      t1 := LowerCase(StringReplace(texto, '_', ' ', [rfReplaceAll]));
      Result := UpperCase (LeftStr(t1, 1))  + MidStr(t1, 2, Length(t1)-1);
    end
  else
    begin
      t1 := LowerCase(texto);
      Result := UpperCase (LeftStr(t1, 1))  + MidStr(t1, 2, Length(t1)-1);
    end;
end;

function Tdm.GerarGuid: string;
var
  id: TGUID;
  guid:String;
begin
  try
    Result := '';
    CreateGUID(id);
    guid := GUIDToString(id);
    guid := StringReplace(guid,'{','',[rfReplaceAll]);
    guid := StringReplace(guid,'}','',[rfReplaceAll]);
    Result := guid;
  except on e:exception do
    begin
    end;
  end;
end;

function Tdm.IncluirTag(sql: string): string;
var
  x: integer;
  c, sql_novo, auxWhere, auxOrder, palavra: string;
  pAberto: integer;
  pxOrder: integer;
  temWhere, temOrder: boolean;
begin
  pAberto :=0;
  pxOrder :=-1;
  palavra := '';
  sql_novo := '';

  for x:=1 to Length(sql) do
    begin
      c := sql[x];
      if (c=#13) then palavra:='';
      sql_novo := sql_novo + c;
      if (c='(') then pAberto := pAberto+1;
      if (c=')') then pAberto := pAberto-1;
      palavra := palavra + c;
      if (c = ' ') then
        begin
          if ((UpperCase(trim(palavra)) = 'WHERE') AND (pAberto = 0)) then temWhere := true;
          if ((UpperCase(trim(palavra)) = 'ORDER') AND (pAberto = 0)) then
            begin
              temOrder := true;
              pxOrder := x-6;
            end;
          palavra := '';
        end;
    end;
  if temWhere then auxWhere := '/*WHERE_ADD*/' else auxWhere := '/*WHERE_NEW*/';
  if temOrder then auxOrder := '/*ORDER_ADD*/' else
     begin
       auxOrder := '/*ORDER_NEW*/';
       pxOrder := Length(sql);
     end;
  Result := MidStr(sql, 0, pxOrder) + ' ' + auxWhere + ' ' + MidStr(sql, pxOrder+1, Length(sql)-1) + ' ' + auxOrder;
end;

function Tdm.RetiraCaracter(sql: string): string;
var
  x: integer;
  c,c2, aux: string;
begin
  aux := '';
  c2:='';
  for x:=1 to Length(sql) do
    begin
      c := sql[x];
      if ((c=#$D) or (c=#$A)) then aux:=trim(aux)+' ' else if ((c= ' ') and (c2 <> ' ')) then aux := aux+c else aux := aux+c;
      c2 := c;
    end;
  Result := StringReplace(aux, '  ', ' ', [rfReplaceAll]);
end;

function Tdm.SqlEhValido(vSql: string): boolean;
var
  q: TFDQuery;
begin
  try
    q := TFDQuery.Create(nil);
    q.Connection := cnn;
    q.SQL.Text := vSql;

    q.Prepare;
    FListaCampos := TStringList.Create;
    q.GetFieldNames(FListaCampos);
    Result := true;
    FreeAndNil(q);
    except on e: exception do
      begin
        MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0);
        Result := false;
        exit;
      end
   end;
end;
end.
