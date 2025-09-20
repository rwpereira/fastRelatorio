unit unitProcvariaveisRelNovo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinOffice2010Blue, cxCheckBox,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxTextEdit, cxLabel, ExtCtrls, Menus, StdCtrls,
  cxButtons, cxMemo, DB, cxSpinEdit,
  dxSkinOffice2007Blue, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, IBX.IBCustomDataSet, IBX.IBQuery,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ComCtrls;

type
  TformProcVariaveisRelNovo = class(TForm)
    btnFechar: TcxButton;
    btnGravar: TcxButton;
    grpVariavel: TGroupBox;
    dbeVariavel: TcxTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    dbeTipo: TcxComboBox;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    grpPosicao: TGroupBox;
    dbeEsquerda: TcxSpinEdit;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    dbeSuperior: TcxSpinEdit;
    dbeLargura: TcxSpinEdit;
    cxLabel11: TcxLabel;
    dbeAltura: TcxSpinEdit;
    cxLabel12: TcxLabel;
    dbeColunas: TcxSpinEdit;
    cxLabel13: TcxLabel;
    grpSQL: TGroupBox;
    dbeCampoChave: TcxTextEdit;
    cxLabel6: TcxLabel;
    dbeCampoDescricao: TcxTextEdit;
    cxLabel7: TcxLabel;
    dbeSQL: TcxMemo;
    cxLabel8: TcxLabel;
    btnSQL: TcxButton;
    dbeValorPadrao: TcxTextEdit;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    dbeComentario: TcxTextEdit;
    chkFiltro: TcxCheckBox;
    chkObrigatorio: TcxCheckBox;
    dbeDescricao: TcxTextEdit;
    cxLabel1: TcxLabel;
    procedure btnFecharClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnGravarClick(Sender: TObject);
    procedure dbeTipoPropertiesEditValueChanged(Sender: TObject);
    procedure btnSQLClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    function FTipo(tipo: string): string;
    function ENulo(campo: string): string;
    function Obrig(EhObrig: boolean): string;
  public
    F_relatorio_parametro: string;
    FEditando: boolean;
    FGuidRelatorio: string;
    Alterado: boolean;
    NomePadrao: string;
  end;

var
  formProcVariaveisRelNovo: TformProcVariaveisRelNovo;

implementation

uses unitDm, StrUtils;

{$R *.dfm}

procedure TformProcVariaveisRelNovo.btnFecharClick(Sender: TObject);
begin
  if alterado  then ModalResult := mrOk else
  close;
end;

procedure TformProcVariaveisRelNovo.FormClose(Sender: TObject;  var Action: TCloseAction);
begin
  Action := caFree;
  formProcVariaveisRelNovo := nil;
end;

procedure TformProcVariaveisRelNovo.btnGravarClick(Sender: TObject);
var
  qry : TFDQuery;

begin
  if trim(dbeVariavel.Text)='' then
    begin
      MessageDlg('Favor informar o nome da variável.', mtError, [mbOK], 0);
      dbeVariavel.SetFocus;
      exit;
    end;

  if trim(dbeDescricao.Text)='' then
    begin
      MessageDlg('Favor informar a descrição do parâmetro.', mtError, [mbOK], 0);
      dbeDescricao.SetFocus;
      exit;
    end;

  if LeftStr(dbeVariavel.Text, 2)<>'v_' then
    begin
      MessageDlg('O nome da variável deve começar com v_', mtError, [mbOK], 0);
      dbeVariavel.SetFocus;
      exit;
    end;

  if trim(dbeTipo.Text)='' then
    begin
      MessageDlg('Favor informar o tipo de campo.', mtError, [mbOK], 0);
      dbeTipo.SetFocus;
      exit;
    end;


  try
    if (FEditando) then
      begin
        qry := TFDQuery.Create(nil);
        qry.Connection := dm.cnn;
        qry.SQL.Text := 'update fs_relatorio_parametro set i_fs_relatorio = ' + QuotedStr(FGuidRelatorio) + ', ' +
                        ' nome = ' + QuotedStr(LowerCase(dbeVariavel.Text)) + ', ' +
                        ' descricao = ' + QuotedStr(dbeDescricao.Text) + ', ' +
                        ' tipo = ' + QuotedStr(FTipo(dbeTipo.Text)) + ', ' +
                        ' comentario = ' + ENulo(dbeComentario.Text) + ', ' +
                        ' obrigatorio = ' + Obrig(chkObrigatorio.Checked) + ', ' +
                        ' valor_padrao = ' + ENulo(dbeValorPadrao.Text) + ', ' +
                        ' sql_campo = ' + ENulo(dbeSQL.Lines.Text) + ', ' +
                        ' sql_chave = ' + ENulo(dbeCampoChave.Text) + ', ' +
                        ' sql_descricao = ' + ENulo(dbeCampoDescricao.Text) + ', ' +
                        ' filtro = ' + Obrig(chkFiltro.Checked) + ', ' +
                        ' posicao_x = ' + QuotedStr(dbeEsquerda.Text) + ', ' +
                        ' posicao_y = ' + QuotedStr(dbeSuperior.Text) + ', ' +
                        ' largura = ' + QuotedStr(dbeLargura.Text) + ', ' +
                        ' altura = ' + QuotedStr(dbeAltura.Text) + ', ' +
                        ' colunas = ' + QuotedStr(dbeColunas.Text) +
                        ' where i_fs_relatorio_parametro = ' + QuotedStr(F_relatorio_parametro);
        qry.ExecSQL;
        FreeAndNil(qry);
        dm.ultima_variavel_adicionada := LowerCase(dbeVariavel.Text);
        if (dbeVariavel.Text <> NomePadrao) then Alterado := true;
      end
    else
      begin
        qry :=  TFDQuery.Create(nil);
        qry.Connection := dm.cnn;
        qry.close;
        qry.SQL.Text := 'insert into fs_relatorio_parametro (i_fs_relatorio_parametro, i_fs_relatorio, nome, descricao, tipo, comentario, obrigatorio, valor_padrao, ' +
                        '                     sql_campo, sql_chave, sql_descricao, filtro, posicao_x, posicao_y, largura, altura, colunas) values ( ' +
                         QuotedStr(dm.GerarGuid) + ', ' +
                         QuotedStr(FGuidRelatorio) + ', ' +
                         QuotedStr(LowerCase(dbeVariavel.Text)) + ', ' +
                         QuotedStr(dbeDescricao.Text) + ', ' +
                         QuotedStr(FTipo(dbeTipo.Text)) + ', ' +
                         ENulo(dbeComentario.Text) + ', ' +
                         Obrig(chkObrigatorio.Checked) + ', ' +
                         ENulo(dbeValorPadrao.Text) + ', ' +
                         ENulo(dbeSQL.Lines.Text) + ', ' +
                         ENulo(dbeCampoChave.Text) + ', ' +
                         ENulo(dbeCampoDescricao.Text) + ', ' +
                         Obrig(chkFiltro.Checked) + ', ' +
                         QuotedStr(dbeEsquerda.Text) + ', ' +
                         QuotedStr(dbeSuperior.Text) + ', ' +
                         QuotedStr(dbeLargura.Text) + ', ' +
                         QuotedStr(dbeAltura.Text) + ', ' +
                         QuotedStr(dbeColunas.Text) +  ')';
        qry.ExecSQL;
        FreeAndNil(qry);
        dm.ultima_variavel_adicionada := LowerCase(dbeVariavel.Text);
        Alterado := true;
//        ModalResult := MB_OK;
      end;
     MessageDlg('Gravado com sucesso.', mtInformation, [mbOK], 0);
  except on e:exception do
    begin
      MessageDlg('Erro:' + e.Message, mtError, [mbOK],0);
      exit;
    end;
  end;
end;

procedure TformProcVariaveisRelNovo.dbeTipoPropertiesEditValueChanged(Sender: TObject);
begin
  if ((trim(dbeTipo.Text)= 'Lista') or (trim(dbeTipo.Text)= 'Seleção')) then
    begin
      btnSQL.Enabled            := true;
      dbeCampoChave.Enabled     := true;
      dbeCampoDescricao.Enabled := true;
      dbeColunas.Enabled        := false;
    end
  else
  if (trim(dbeTipo.Text)= 'Opção') then
    begin
      btnSQL.Enabled            := false;
      dbeCampoChave.Enabled     := true;
      dbeCampoDescricao.Enabled := true;
      dbeColunas.Enabled        := true;
    end
  else
    begin
      btnSQL.Enabled            := false;
      dbeCampoChave.Enabled     := false;
      dbeCampoDescricao.Enabled := false;
      dbeColunas.Enabled        := false;
    end;
end;

function TformProcVariaveisRelNovo.FTipo(tipo: string): string;
begin
  if (tipo = 'Data')    then Result := 'D' else
  if (tipo = 'Hora')    then Result := 'H' else
  if (tipo = 'Opção')   then Result := 'O' else
  if (tipo = 'Texto')   then Result := 'T' else
  if (tipo = 'Check')   then Result := 'C' else
  if (tipo = 'Lista')   then Result := 'L' else
  if (tipo = 'Seleção') then Result := 'S' else
  if (tipo = 'Texto Longo') then Result := 'A' else Result := tipo;
end;

function TformProcVariaveisRelNovo.ENulo(campo: string): string;
begin
  if(campo = '') then Result := 'null' else Result := QuotedStr(campo);
end;

function TformProcVariaveisRelNovo.Obrig(EhObrig: boolean): String;
begin
  if (EhObrig) then result := '1' else Result := '0';
end;

procedure TformProcVariaveisRelNovo.btnSQLClick(Sender: TObject);
begin
   dbeSQL.Enabled := not dbeSQL.Enabled;
end;

procedure TformProcVariaveisRelNovo.FormCreate(Sender: TObject);
begin
  Alterado := false;
end;

end.
