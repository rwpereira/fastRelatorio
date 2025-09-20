unit unitClassRel;

interface

uses
   Windows, Graphics, Classes, Dialogs, strUtils, Printers, DB, Controls, frxClass, Math,
   IniFiles, Forms, FireDAC.Stan.Intf, FireDAC.Stan.Option,FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
   FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,FireDAC.Comp.DataSet, FireDAC.Comp.Client,
   frxFDComponents;

type
  TRel = class
  private
    FDC : TfrxFDComponents;
    FTipoRelatorio: integer;

    FTop: Extended;

    FLista: TStringList;
    FSql: TStringList;
    FFator: Extended;
    FLargura: Extended;
    FAltura    : Extended;
    FTitulo    : string;
    FOrientacao: integer;
    Ffs_sistema: string;
    Fsistema   : string;
    FRel: TfrxReport;
    FData     : TfrxDataPage;
    FQry      : TfrxFDQuery;
    FPagina   : TfrxReportPage;
    FCabPagina: TfrxPageHeader;
    FMemTitulo: TfrxMemoView;
    FMaster   : TfrxMasterData;
    FMemZebra : TfrxMemoView;
    FMemDados : TfrxMemoView;
    FCabColuna: TfrxColumnHeader;
    FGrupo    : TfrxGroupHeader;
    FMemCabecalho: TfrxMemoView;
    FRodPagina    : TfrxPageFooter;

    FGuid: string;
    fTemVariavel : boolean;
    FUltPosX      : integer;
    FUltPosY      : integer;
    FXInicial     : integer;
    FYInicial     : integer;
    FXGravado     : integer;
    FYGravado     : integer;
    FGrade        : integer;
    arq           : TIniFile;
    FAlturaEdit   : integer;
    FAlturaMemo   : integer;
    FEspVertical  : integer;
    FEspHorizontal: integer;
    FAlturaComp   : integer;
    FLarguraComp  : integer;
    FLarguraTela  : integer;
    FAlturaTela   : integer;
    FDsTipoCampo  : string;
    FDsTipoField  : string;
    FListaCampo   : TStringList;
    FTipoCampo    : TStringList;
    FTipoField    : TStringList;
    FTipoFieldSize: TStringList;
    FSQL_COMP     : string;
    FSQL_CHAVE    : string;
    FSQL_DESCRICAO: string;
    FComp         : string;
    FTabela       : string;
    qryTemChave   : TFDQuery;



    procedure CriarData;
    procedure CriarQuery;
    procedure CriarPagina;
    procedure CriarCabecalhoPagina;
    procedure CriarCampoTitulo;
    procedure CriarMaster;
    procedure CriarMemZebra;
    procedure CriarMemDados;
    procedure CriarCabecalhoColuna;
    procedure CriarMemCabecalho;
    procedure CriarRodPagina;
    procedure CriarAgrupamentoCampo;

    function CriarRelatorioCategoria: boolean;
    function CriarTipoRelatorio: boolean;
    function CriarRelatorio: boolean;
    function CriarFsRelatorio: boolean;

    procedure EncaixarNaGrade;
    procedure CalculaLarguraComp(NomeCampo: string);
    procedure VerificaSeTemChave(NomeCampo: string);


//    function CriarRel(tipo: integer): boolean;
  public
    FNomeRel: string;
    FRelatorio: integer;
    constructor Create(Lista: TStringList; Orientacao: Integer; Sql: TStringList; Titulo: string);
    function CriarRelPesq(tipo: integer): boolean;
    function CriarRelCad(tipo: integer): boolean;
    function QtdParam: integer;
    procedure Designer;
    procedure CriarVariavel(Nome: string);
    procedure ConfiguraCriarCampo(NomeCampo: string);
    procedure IncluirScriptFiltro;
    procedure IncluirScriptChave;
    procedure CriarTela;

    property Guid: string read FGuid;
    property frxReport: TfrxReport read FRel;
    procedure BuscaTipoCampos;
    function SalvarStream: TMemoryStream;
  end;

implementation

uses unitDm, SysUtils, frxCustomDB;

{ TRel }

constructor TRel.Create(Lista: TStringList; Orientacao: integer; Sql: TStringList; Titulo: string);
begin
  fTemVariavel := false;
  FLista := Lista;
  FFator := 37.7953;
  FOrientacao := Orientacao;
  FSql        := Sql;
  FTitulo     := Titulo;

  FGuid       := dm.GerarGuid;

  FDC  := TfrxFDComponents.Create(nil);
  FDC.DefaultDatabase := dm.cnn;
  FRel := TfrxReport.Create(nil);
  FRel.Variables.Add.Name := ' Sistema';
  if FOrientacao = 0 then
    begin
      FLargura := 19;
      FAltura  := 27.7;
    end
  else
    begin
      FLargura := 27.7;
      FAltura  := 19;
    end;
  arq := TIniFile.Create(ExtractFilePath(Application.ExeName) + '\FastRelatorio.ini');
  FGrade:= arq.ReadInteger('Tela', 'Grade', 10);
  FAlturaEdit    := 21;
  FAlturaMemo    := 60;
  FEspHorizontal := 80;
  FEspVertical   := 10;
  FAlturaTela    := 500;
  FLarguraTela   := 700;
  FXInicial      := 100;
  FYInicial      := 20;
  FXGravado      := 0;
  FYGravado      := 0;
  FTipoCampo     := TStringList.Create;
  FListaCampo    := TStringList.Create;
  FTipoFieldSize := TStringList.Create;
  FTipoField     := TStringList.Create;

  qryTemChave := TFDQuery.Create(nil);
  qryTemChave.Connection := dm.cnn;
  qryTemChave.SQL.Text := 'SELECT FIRST 1 CAMPO_LIGACAO, CAMPO_DESCRICAO, TEXTO_SQL FROM WR_SQL_COMBO(:TABELA, :CAMPO) ORDER BY QTD_CAMPO_CHAVE';

  FTabela := dm.BuscaNomeTabela(Sql.Text);
//  BuscaTipoCampos;
end;

procedure TRel.CriarCabecalhoColuna;
begin
  FCabColuna := TfrxColumnHeader.Create(FRel);
  with FCabColuna do
    begin
      Parent := FPagina;
      Name   := 'CabecalhoColuna';
      Height := 0.4 * FFator;
      Left   := 0;
      Width  := FLargura * FFator;
      Top    := 0.5 * FFator;
    end;
end;

procedure TRel.CriarRodPagina;
begin
  FRodPagina := TfrxPageFooter.Create(FRel);
  with FRodPagina do
    begin
      Parent := FPagina;
      Name   := 'Rodape';
      Left   := 0;
      Width  := FLargura * FFator;
      Height := 0.4 * FFator;
      Top    := 19 * FFator;
      Tag    := 1;
    end;
end;

procedure TRel.CriarCabecalhoPagina;
begin
  FCabPagina := TfrxPageHeader.Create(FCabPagina);
  with FCabPagina do
    begin
      Name   := 'CabecalhoPagina';
      Parent := FPagina;
      Height := 1.5 * FFator;
      Width  := FLargura * FFator;
      Left   := 0;
      Top    := 0.5 * FFator;
      Tag    := 1;
    end;
end;

procedure TRel.CriarCampoTitulo;
begin
  FMemTitulo := TfrxMemoView.Create(FRel);
  with FMemTitulo do
    begin
      Parent    := FCabPagina;
      Name      := 'titulo1';
      TagStr    := 'titulo1';
      SetBounds(3*FFator, 0.5* FFator, (FLargura-6) * FFator, 0.6 * FFator);
      HAlign    := haCenter;
      Memo.Text := FTitulo;
      HideZeros := true;
      Font.Style := [fsBold];
    end;
end;

procedure TRel.CriarData;
begin
  FData       := TfrxDataPage.Create(FRel);
  FData.Height := 1000;
  FData.Name   := 'Data';
  FData.Width  := 1000;
end;

function TRel.CriarFsRelatorio: boolean;
begin

end;

procedure TRel.CriarMaster;
begin
  FMaster := TfrxMasterData.Create(FRel);
  with FMaster do
    begin
      Parent    := FPagina;
      Name      := 'MasterData';
      Height    := 0.4 * FFator;
      DataSet   := FQry;
      Top       := FTop * FFator;
      Width     := FLargura * FFator;
      Stretched := true;
    end;
end;

procedure TRel.CriarMemCabecalho;
var
  posX, tam: Extended;
  x: integer;
begin
  posX := 0;
  tam  := FLargura/FLista.Count;
  for x:=0 to FLista.Count-1 do
    begin
      FMemCabecalho := TfrxMemoView.Create(FRel);
      with FMemCabecalho do
        begin
          Parent    := FCabColuna;
          Name      := 'cab_' + FLista.Strings[x];
          Memo.Text := dm.formataNome(FLista.Strings[x]);
          Font.Size := 8;
          SetBounds(posX * FFator, 0, tam * FFator, 0.4 * FFator);
          Frame.Typ := [ftLeft, ftTop, ftRight, ftBottom];
          Frame.Width := 0.5;
          Color       := $00F0F0F0;
          HideZeros   := true;
          posX := posX + tam;
        end;
    end;
end;

procedure TRel.CriarMemDados;
var
  posX, tam : Extended;
  x: integer;
begin
  posX := 0;
  tam  := FLargura/FLista.Count;
  for x:=0 to FLista.Count-1 do
    begin
      FMemDados     := TfrxMemoView.Create(FRel);
      with FMemDados do
        begin
          Parent    := FMaster;
          Memo.Text := '[qryDados."' + FLista.Strings[x] + '"]';
          Font.Size := 8;
          Name      := 'EDT_' + FLista.Strings[x];
          SetBounds(posX * FFator, 0, tam * FFator, 0.4 * FFator);
          Frame.Typ := [ftLeft, ftTop, ftRight, ftBottom];
          Frame.Width := 0.5;
          StretchMode := smMaxHeight;
          HideZeros   := true;
          posX := posX + tam;
        end;
    end;
end;

procedure TRel.CriarMemZebra;
begin
  FMemZebra := TfrxMemoView.Create(FRel);
  with FMemZebra do
    begin
      Parent    := FMaster;
      Highlight.Condition := '<line#> mod 2 = 0';
      Color     := $00F0F0F0;
      Name      := 'EDT_ZEBRA';
      SetBounds(0, 0, FLargura * FFator, 0.4 * FFator);
      StretchMode := smMaxHeight;
      HideZeros   := true;
    end;
end;

procedure TRel.CriarPagina;
begin
  FPagina := TfrxReportPage.Create(FRel);
  With FPagina do
    begin
      Name         := 'Grafico';
      Parent       := FRel;
      Tag          := 1;
      BottomMargin := 10;
      LeftMargin   := 10;
      TopMargin    := 10;
      RightMargin  := 10;
      LargeDesignHeight := True;
      if FOrientacao = 0 then Orientation := poPortrait else Orientation := poLandscape;
    end;
end;

procedure TRel.CriarQuery;
var
  x: integer;
begin
  FQry          := TfrxFDQuery.Create(FRel);
  FQry.Name     := 'qryDados';
  FQry.Parent   := FData;
  FQry.Left     := 100;
  FQry.Top      := 100;
  FQry.SQL.Text := FSql.Text;
  FRel.DataSets.Add(FQry);

  FUltPosX := FXInicial;
  FUltPosY := FYInicial;
  EncaixarNaGrade;
  FXGravado:= 20;

  for x:=0 to FQry.Params.Count-1 do
    begin
      CriarVariavel(FQry.Params[x].Name);
      FQry.Params[x].DataType   := ftString;
      FQry.Params[x].Expression := '<'+ LowerCase(FQry.Params[x].Name) + '>';
    end;
end;

function TRel.CriarRelCad(tipo: integer): boolean;
begin
  CriarData;
  CriarQuery;
  CriarPagina;
  FPagina.Frame.Typ    := [ftLeft, ftTop, ftRight, ftBottom];
  FPagina.Frame.Width  := 0.5;

  CriarCabecalhoPagina;
  CriarCampoTitulo;
  CriarAgrupamentoCampo;
  CriarMaster;
  FMaster.Height :=0;
  CriarRodPagina;

  if (tipo=1) then
    begin
      if not CriarRelatorioCategoria then exit;
    end
  else if (tipo=2) then
    begin
      if not CriarTipoRelatorio then exit;
      if not CriarRelatorio then exit;
    end;
  Result := true;
end;

function TRel.CriarRelPesq(tipo: integer): boolean;
begin
  CriarData;
  CriarQuery;
  if (fTemVariavel) then CriarTela;
  CriarPagina;
  CriarCabecalhoPagina;
  CriarCampoTitulo;
  CriarMaster;
  CriarMemZebra;
  CriarMemDados;
  CriarCabecalhoColuna;
  CriarMemCabecalho;
  CriarRodPagina;

  if (tipo=1) then
    begin
      if not CriarRelatorioCategoria then exit;
    end
  else if (tipo=2) then
    begin
      //if not CriarTipoRelatorio then exit;
//      if not CriarRelatorio then exit;
    end;
  Result := true;
end;


function TRel.CriarRelatorioCategoria: boolean;
begin
  Result := true;
end;

function TRel.CriarTipoRelatorio: boolean;
var
  q: TFDQuery;
begin
  try
    q := TFDQuery.Create(nil);
    q.Connection := dm.cnn;
    q.SQL.Text := 'select coalesce(max(i_tipo_relatorio),0)+1 proximo from tipo_relatorio where i_sistema='+ Fsistema +' and padrao = ''N''';
    q.Open;
    FTipoRelatorio := q.Fields[0].AsInteger;
    q.Close;

    q.sql.Text := 'insert into tipo_relatorio(i_sistema, i_tipo_relatorio, descricao, padrao, configuravel) values (' +
                  Fsistema + ','+ IntToStr(FTipoRelatorio) + ','+ QuotedStr(FTitulo) + ',' + QuotedStr('N') + ',1)';
    q.ExecSQL;
    q.Transaction.CommitRetaining;
    q.Close;
    FreeAndNil(q);
    Result := true;
    except on e:exception do
      begin
        MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0 );
        Result := false;
        exit;
      end;
   end;
end;

function TRel.CriarRelatorio: boolean;
var
  q: TFDQuery;
  MS:TMemoryStream;
  nomeRel: string;
begin
  try
    q := TFDQuery.Create(nil);
    q.Connection := dm.cnn;
    q.SQL.Text := 'select coalesce(max(i_relatorio),0)+1 proximo from relatorio where padrao = ''N''';
    q.Open;
    FRelatorio := q.Fields[0].AsInteger;
    q.Close;


    nomeRel := QuotedStr('N' + StringOfChar('0',4-Length(IntToStr(FRelatorio)))+IntToStr(FRelatorio) + ' - ' +  FTitulo);
    FNomeRel := nomeRel;

    q.sql.Text := 'insert into relatorio(i_relatorio, relatorio, nome, i_tipo_relatorio, i_sistema, padrao, padrao_tipo_relatorio, guid, protegido, i_tipo_modelo, uso_padrao) values (' +
                  IntToStr(FRelatorio) + ', :w_relatorio, '+ nomeRel + ',' +  IntToStr(FTipoRelatorio) + ',' + Fsistema + ',' +
                  QuotedStr('N') +',' + QuotedStr('N') +',' + QuotedStr(FGuid)+',0,2,1)';
    MS := TMemoryStream.Create;

    FRel.SaveToStream(MS);
    q.ParamByName('w_relatorio').LoadFromStream(ms, ftBlob);

//    q.ParamByName('w_relatorio').LoadFromStream(BlobStream, ftBlob);

//    BlobStream:= q.CreateBlobStream(q.FieldByName('RELATORIO'),bmWrite);
//    FRel.SaveToStream(BlobStream);
    q.ExecSQL;
    q.Transaction.CommitRetaining;
    q.Close;
    FreeAndNil(q);
    Result := true;
    except on e:exception do
      begin
        MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0 );
        Result := false;
        exit;
      end;
   end;
end;


procedure TRel.Designer;
begin
  FRel.DesignReport();
end;

procedure TRel.CriarVariavel(Nome: string);
var
  q: TFDQuery;
begin
  FRel.Variables.AddVariable('Sistema', Nome,'');
  try
    fTemVariavel := true;

    ConfiguraCriarCampo(Nome);

    q := TFDQuery.Create(nil);
    q.Connection := dm.cnn;

    q.SQL.Text := 'insert into relatorio_parametro(guid_relatorio, nome, descricao, tipo, obrigatorio, filtro, sql, sql_chave, sql_descricao, posicao_x, posicao_y, largura, altura) values ( ' +
                   QuotedStr(FGuid) + ',' + QuotedStr(LowerCase(Nome)) + ',' + QuotedStr(dm.formataNome( Nome)) + ',' + QuotedStr(FComp) + ',0,1,' +
                   FSQL_COMP+',' + FSQL_CHAVE + ',' + FSQL_DESCRICAO + ', '+ IntToStr(FUltPosX) + ',' + IntToStr(FUltPosY) +',' +IntToStr(FLarguraComp) + ',' +  IntToStr(FAlturaComp) +
                     ')';
    q.ExecSQL;
    q.Transaction.CommitRetaining;

    FXGravado := FUltPosX+FLarguraComp;
    FYGravado := FUltPosY+FAlturaComp;

    FreeAndNil(q);
    except on e:exception do
      begin
        MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0 );
        exit;
      end;
  end;
end;

procedure TRel.IncluirScriptFiltro;
begin
  with FRel.ScriptText do
    begin
      Clear;
      Add('begin');
      Add('  if (trim(<v_filtro_grade>)<>'''') then');
      Add('    begin');
      Add('      qryDados.Sql.Text := ''select * from ('' + qryDados.sql.text + '') where '' + <v_filtro_grade>;');
      Add('    end;');
      Add('end.');
    end;
end;

procedure TRel.CriarAgrupamentoCampo;
var
  tam: Extended;
  x: integer;
begin
  FTop := 3.6;
  tam  := FLargura/FLista.Count;
  for x:=0 to FLista.Count-1 do
    begin
      FGrupo := TfrxGroupHeader.Create(FRel);
      with FGrupo do
        begin
          Name := 'grp_'+FLista.Strings[x];
          Condition := '1';
          Parent    := FPagina;
          Left      := 0;
          Top       := FTop * FFator;
          Height    := 1 * FFator;
          Width     := FLargura * FFator;
          Stretched := true;
          FTop      := FTop + 1.6;

          FMemDados := TfrxMemoView.Create(FRel);
          FMemDados.Parent    := FGrupo;
          FMemDados.Memo.Text := '[qryDados."' + FLista.Strings[x] + '"]';
          FMemDados.Font.Size := 8;
          FMemDados.Top       := 0;
          FMemDados.Name      := 'edt_' + FLista.Strings[x];
          FMemDados.SetBounds(4 * FFator, 0, (FLargura-4) * FFator , 0.8 * FFator);
          FMemDados.StretchMode := smMaxHeight;
          FMemDados.HideZeros   := true;

          FMemDados := TfrxMemoView.Create(FRel);
          FMemDados.Parent     := FGrupo;
          FMemDados.Name       := 'lbl_' + FLista.Strings[x];
          FMemDados.Memo.Text  := dm.formataNome(FLista.Strings[x]) + ':   ';
          FMemDados.Font.Size  := 8;
          FMemDados.Font.Style := [fsBold];
          FMemDados.HAlign     := haRight;
          FMemDados.SetBounds(0, 0, 4 * FFator, 0.8 * FFator);
          FMemDados.HideZeros  := true;
       end;
    end;
end;

procedure TRel.IncluirScriptChave;
begin
  with FRel.ScriptText do
    begin
      Clear;
      Add('begin');
      Add('  if (trim(<v_chave>)<>'''') then');
      Add('    begin');
      Add('      qryDados.Sql.Text := ''select * from ('' + qryDados.sql.text + '') where '' + <v_chave>;');
      Add('    end;');
      Add('end. ');
    end;

end;

procedure TRel.CriarTela;
var
  q: TFDQuery;
begin
  try
    q := TFDQuery.Create(nil);
    q.Connection := dm.cnn;
    q.SQL.Text := 'insert into relatorio_tela(guid_relatorio, largura, altura, titulo, descricao, ativo, posicao_x, posicao_y) values ( ' +
                   QuotedStr(FGuid) + ',500,400,' + QuotedStr(FTitulo) + ',' + QuotedStr('Descrição') + ',1,500,200)';
    q.ExecSQL;

    q.Transaction.CommitRetaining;
    FreeAndNil(q);
    except on e:exception do
      begin
        MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0 );
        exit;
      end;
  end;

end;

function TRel.QtdParam: integer;
begin
  Result := FQry.Params.Count;
end;

function TRel.SalvarStream: TMemoryStream;
var
  str: TMemoryStream;
begin
  try
    str := TMemoryStream.Create;
    FRel.SaveToStream(str);
    Result := str;

  finally

  end;
end;

procedure TRel.ConfiguraCriarCampo(NomeCampo: string);
var
  t, aux: integer;
begin
  FAlturaComp  := FAlturaEdit;
  FDsTipoCampo := 'Letras';
//  FDsTipoCampo := FTipoCampo[FListaCampo.IndexOf(NomeCampo)];
  FDsTipoField := 'ftString';
//  FDsTipoField := FTipoField[FListaCampo.IndexOf(NomeCampo)];
  FTipoField     := TStringList.Create;
  FTipoFieldSize := TStringList.Create;

  FSQL_COMP      := 'null';
  FSQL_CHAVE     := 'null';
  FSQL_DESCRICAO := 'null';


  CalculaLarguraComp(NomeCampo);
  VerificaSeTemChave(NomeCampo);

  //Arrumando as posições
  if ((FDsTipoField = 'ftBlob') or (FDsTipoField = 'ftMemo') or (FDsTipoField = 'ftFmtMemo')) then
    begin
      FAlturaComp := FAlturaMemo;
      FUltPosX := 10;
      FUltPosY := FYGravado + FEspVertical + 20;
    end
  else
    begin
      FUltPosX := FXGravado+FEspHorizontal;

      if ((FUltPosX+ FLarguraComp + 30) > FLarguraTela) then
        begin
          FUltPosX := FXInicial;
          FUltPosY := FYGravado + FEspVertical;
        end;
    end;

  EncaixarNaGrade;

end;

procedure TRel.EncaixarNaGrade;
var
  aux: integer;
begin
  //Coloca dentro da grade
  aux      := FUltPosX mod FGrade;
  if(aux <= (FGrade/2)) then aux:= aux*-1 else aux:=FGrade-aux;
  FUltPosX := Floor(FUltPosX+aux);

  aux      := FUltPosY mod FGrade;
  if(aux <= (FGrade/2)) then aux := aux*-1 else aux := FGrade-aux;
  FUltPosY := Floor(FUltPosY+aux);

end;

procedure TRel.CalculaLarguraComp(NomeCampo: string);
var
  t: integer;
begin
//  FDsTipoCampo := FTipoCampo[FListaCampo.IndexOf(NomeCampo)];
//  FDsTipoCampo := 'ftString';
  if (FDsTipoField = 'ftDate')    then begin FLarguraComp :=  90; FComp := 'D'; end else
  if (FDsTipoField = 'ftInteger') then begin FLarguraComp :=  60; FComp := 'T'; end else
  if (FDsTipoField = 'ftSmallint')then begin FLarguraComp := 100; FComp := 'C'; end else
  if (FDsTipoField = 'ftFloat')   then begin FLarguraComp :=  80; FComp := 'T'; end else
  if (FDsTipoField = 'ftString')  then begin FLarguraComp := 100; FComp := 'T'; end else
  if (FDsTipoField = 'ftTime')    then begin FLarguraComp :=  60; FComp := 'H'; end else
  if (FDsTipoField = 'ftBlob')    then begin FLarguraComp := 660; FComp := 'A'; end else
  if (FDsTipoField = 'ftMemo')    then begin FLarguraComp := 660; FComp := 'A'; end else
  if (FDsTipoField = 'ftFmtMemo') then begin FLarguraComp := 660; FComp := 'A'; end
  else
    begin
      FComp := 'T';
//      t := StrToInt(FTipoFieldSize[FListaCampo.IndexOf(NomeCampo)]);
      t := 100;
      FLarguraComp := t * 8;
      if(FLarguraComp>(FLarguraTela-FXInicial-35)) then FLarguraComp :=(FLarguraTela-FXInicial-35);
      if(FLarguraComp<50) then FLarguraComp := 50;
    end;
end;

procedure TRel.VerificaSeTemChave(NomeCampo: string);
begin
  with qryTemChave do
    begin
     try
       Close;
       ParamByName('TABELA').Value := FTabela;
       ParamByName('CAMPO').Value  := NomeCampo;
       Open;
       if RecordCount > 0 then
         begin
           FComp := 'L';
           FDsTipoCampo := 'Letras';
           FLarguraComp   := 300;
           FSQL_CHAVE     := QuotedStr(Fields[0].AsString);
           FSQL_DESCRICAO := QuotedStr(Fields[1].AsString);
           FSQL_COMP      := dm.IncluirTag(QuotedStr(Fields[2].AsString));
         end;
       except on e:exception do
         begin
           MessageDlg('Erro: ' + e.Message, mtError,[mbOK], 0 );
           exit;
         end;
     end
   end;
end;

procedure TRel.BuscaTipoCampos;
var
  q: TFDQuery;
  x: integer;
begin
  try
    if trim(FSql.Text)='' then exit;
    q:= TFDQuery.Create(nil);
    q.Connection := dm.cnn;
    if (dm.cnn.Params.DriverID = 'IB')    then q.SQL.Text := 'select first 0 * from (' + fSql.Text + ')' else
    if (dm.cnn.Params.DriverID = 'fb')    then q.SQL.Text := 'select first 0 * from (' + fSql.Text + ')' else
    if (dm.cnn.Params.DriverID = 'MSSQL') then q.SQL.Text := 'select top 0 * from (' + fSql.Text + ') as t ' else
       q.SQL.Text := 'select * from (' + fSql.Text + ') as t1 limit 0';

    q.Prepare;
    q.Open;

    for x :=0 to q.Fields.Count-1 do
      begin
        FListaCampo.Add(q.FieldList[x].FieldName);
        if (q.FieldList[x].DataType = ftDate)      then FTipoCampo.Add('Data') else
        if (q.FieldList[x].DataType = ftTime)      then FTipoCampo.Add('Hora') else
        if (q.FieldList[x].DataType = ftDateTime)  then FTipoCampo.Add('Data Hora') else
        if (q.FieldList[x].DataType = ftTimeStamp) then FTipoCampo.Add('Data Hora') else
        if (q.FieldList[x].DataType = ftInteger)   then FTipoCampo.Add('Inteiro') else
        if (q.FieldList[x].DataType = ftFloat )    then FTipoCampo.Add('Número') else FTipoCampo.Add('Letras');
        FTipoFieldSize.Add(IntToStr(q.FieldList[x].DataSize));

        if (q.FieldList[x].DataType = ftDate)      then FTipoField.Add('ftDate') else
        if (q.FieldList[x].DataType = ftTime)      then FTipoField.Add('ftTime') else
        if (q.FieldList[x].DataType = ftDateTime)  then FTipoField.Add('ftDateTime') else
        if (q.FieldList[x].DataType = ftTimeStamp) then FTipoField.Add('ftTimeStamp') else
        if (q.FieldList[x].DataType = ftFloat)     then FTipoField.Add('ftFloat') else
        if (q.FieldList[x].DataType = ftSmallint)  then FTipoField.Add('ftSmallint') else
        if (q.FieldList[x].DataType = ftBlob)      then FTipoField.Add('ftBlob') else
        if (q.FieldList[x].DataType = ftMemo)      then FTipoField.Add('ftMemo') else
        if (q.FieldList[x].DataType = ftCurrency)  then FTipoField.Add('ftCurrency') else
        if (q.FieldList[x].DataType = ftInteger)   then FTipoField.Add('ftInteger') else
        if (q.FieldList[x].DataType = ftFmtMemo)   then FTipoField.Add('ftFmtMemo') else  FTipoField.Add('ftString');

      end;

   except on e: exception do
     begin
       MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0);
       exit;
     end;
   end;

end;

end.
