unit unitProcVariaveisRel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, unitEditarRelatorio,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, dxSkinsCore, dxSkinOffice2010Blue, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, DB,
  cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Menus, StdCtrls, cxButtons, cxCheckBox,
  cxTextEdit, frxDesgn, frxClass, frxXML, frxVariables, Math, dxSkinOffice2007Blue,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TformProcVariaveisRel = class(TForm)
    grid: TcxGridDBTableView;
    gdLevel1: TcxGridLevel;
    gd: TcxGrid;
    dsParam: TDataSource;
    gridNOME: TcxGridDBColumn;
    gridDESCRICAO: TcxGridDBColumn;
    gridTIPO: TcxGridDBColumn;
    gridOBRIGATORIO: TcxGridDBColumn;
    gridVALOR_PADRAO: TcxGridDBColumn;
    btnFechar: TcxButton;
    btnNovo: TcxButton;
    btnEditar: TcxButton;
    btnExcluir: TcxButton;
    gridFILTRO: TcxGridDBColumn;
    gridEsquerda: TcxGridDBColumn;
    gridSuperior: TcxGridDBColumn;
    gridLargura: TcxGridDBColumn;
    gridAltura: TcxGridDBColumn;
    qryDados: TFDQuery;
    procedure btnFecharClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnNovoClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure gridEditDblClick(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit);
    procedure btnExcluirClick(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    procedure Atualizar;
  public
    formPai: TformEditarRelatorio;
  end;

var
  formProcVariaveisRel: TformProcVariaveisRel;

implementation

uses unitDm, unitProcvariaveisRelNovo;

{$R *.dfm}


procedure TformProcVariaveisRel.FormShow(Sender: TObject);
begin
  Atualizar;
end;

procedure TformProcVariaveisRel.Atualizar;
begin
  qryDados.Close;
  qryDados.ParamByName('w_guid').AsString := formPai.FGuid;
  qryDados.Open;
end;


procedure TformProcVariaveisRel.btnFecharClick(Sender: TObject);
begin
  close;
end;

procedure TformProcVariaveisRel.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := cafree;
  formProcVariaveisRel := nil;
end;


procedure TformProcVariaveisRel.btnNovoClick(Sender: TObject);
var
  Designer: TfrxDesignerForm;
  v: TfrxVariable;      item: TfrxXmlItem;
  varia: TfrxVariables; lista: TStringList;
begin
 if formProcVariaveisRelNovo = nil then
   begin
     Application.CreateForm(TformProcVariaveisRelNovo, formProcVariaveisRelNovo);
     formProcVariaveisRelNovo.FEditando := false;
     formProcVariaveisRelNovo.FGuidRelatorio := formPai.FGuid;
     if ((formProcVariaveisRelNovo.ShowModal) = mrOk) then
       begin
         Atualizar;
         lista := TStringList.Create;
         formPai.frxReport1.Variables.GetCategoriesList(lista, true);
         if (lista.IndexOf('Sistema') = -1) then formPai.frxReport1.Variables.Add.Name := ' Sistema';
         lista.Free;
         formPai.frxReport1.Variables.AddVariable('Sistema', dm.ultima_variavel_adicionada, '');
         formPai.frxDesigner1SaveReport(formPai.frxReport1, false);
       end;
   end;
end;

procedure TformProcVariaveisRel.btnEditarClick(Sender: TObject);
begin
  if (qryDados.RecordCount = 0) then
    begin
      MessageDlg('Não existe nenhum parâmetro para editar.', mtError, [mbOK], 0);
      exit;
    end;

  if (grid.Controller.SelectedRowCount = 0) then
    begin
      MessageDlg('Favor selecionar um parâmetro para editar.', mtError, [mbOK], 0);
      exit;
    end;

  if (formProcVariaveisRelNovo = nil) then
    begin
      Application.CreateForm(TformProcVariaveisRelNovo, formProcVariaveisRelNovo);
      formProcVariaveisRelNovo.FEditando                := true;
      formProcVariaveisRelNovo.FGuidRelatorio           := formPai.FGuid;
      formProcVariaveisRelNovo.F_relatorio_parametro    := qryDados.fieldByName('i_fs_relatorio_parametro').AsString;
      formProcVariaveisRelNovo.dbeDescricao.Text        := qryDados.fieldByName('DESCRICAO').AsString;
      formProcVariaveisRelNovo.dbeVariavel.Text         := qryDados.fieldByName('NOME').AsString;
      formProcVariaveisRelNovo.dbeVariavel.Enabled      := false;
      formProcVariaveisRelNovo.dbeTipo.Text             := qryDados.fieldByName('TIPO2').AsString;
      formProcVariaveisRelNovo.dbeComentario.Text       := qryDados.fieldByName('COMENTARIO').AsString;
      if (qryDados.FieldByName('OBRIGATORIO').AsInteger = 1) then
        formProcVariaveisRelNovo.chkObrigatorio.Checked := true else formProcVariaveisRelNovo.chkObrigatorio.Checked := false;
      formProcVariaveisRelNovo.dbeValorPadrao.Text      := qryDados.fieldByName('VALOR_PADRAO').AsString;
      formProcVariaveisRelNovo.dbeSQL.Lines.Text        := qryDados.fieldByName('SQL_CAMPO').AsString;
      formProcVariaveisRelNovo.dbeCampoChave.Text       := qryDados.fieldByName('SQL_CHAVE').AsString;
      formProcVariaveisRelNovo.dbeCampoDescricao.Text   := qryDados.fieldByName('SQL_DESCRICAO').AsString;
      if (qryDados.FieldByName('FILTRO').AsInteger = 1) then
        formProcVariaveisRelNovo.chkFiltro.Checked := true else formProcVariaveisRelNovo.chkFiltro.Checked := false;
      formProcVariaveisRelNovo.dbeEsquerda.Text         := qryDados.fieldByName('POSICAO_X').AsString;
      formProcVariaveisRelNovo.dbeSuperior.Text         := qryDados.fieldByName('POSICAO_Y').AsString;
      formProcVariaveisRelNovo.dbeLargura.Text          := qryDados.fieldByName('LARGURA').AsString;
      formProcVariaveisRelNovo.dbeAltura.Text           := qryDados.fieldByName('ALTURA').AsString;
      formProcVariaveisRelNovo.dbeColunas.Text          := qryDados.fieldByName('COLUNAS').AsString;
      formProcVariaveisRelNovo.nomePadrao := qryDados.fieldByName('NOME').AsString;

      if ((formProcVariaveisRelNovo.ShowModal) = mrOk) then
        begin
          Atualizar;
          formPai.frxDesigner1SaveReport(formPai.frxReport1, false);
       end;
    end;

end;


procedure TformProcVariaveisRel.gridEditDblClick(Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit);
begin
  btnEditarClick(nil)
end;



procedure TformProcVariaveisRel.btnExcluirClick(Sender: TObject);
var
  q: TFDQuery;
begin
  if (qryDados.RecordCount = 0) then
    begin
      MessageDlg('Não existe nenhum parâmetro para excluir.', mtError, [mbOK], 0);
      exit;
    end;

  if (grid.Controller.SelectedRowCount = 0) then
    begin
      MessageDlg('Favor selecionar um parâmetro para excluir.', mtError, [mbOK], 0);
      exit;
    end;


  if (MessageDlg('Deseja realmente excluir esse parâmetro? ', mtConfirmation, [mbYes, mbNo], 0 ) = mrYes) then
    begin
      q := TFDQuery.Create(nil);
      q.Connection := dm.cnn;
      q.SQL.Text := 'delete from fs_relatorio_parametro where i_fs_relatorio_parametro = ' + QuotedStr(qryDados.fieldByName('i_fs_relatorio_parametro').AsString);
      q.ExecSQL;
      FreeAndNil(q);
      formPai.frxReport1.Variables.DeleteVariable(qryDados.fieldByName('nome').AsString);

      Atualizar;
      formPai.frxDesigner1SaveReport(formPai.frxReport1, false);
     end;
end;

procedure TformProcVariaveisRel.cxButton1Click(Sender: TObject);
begin
{  if formProcRelPrev = nil then
    begin
      Application.CreateForm(TformProcRelPrev, formProcRelPrev);
      formProcRelPrev.FGuid := formProcImportarRelatorio.FGuid;
      formProcRelPrev.ConfigTela;
      formProcRelPrev.Top  := floor ((  Screen.Height - formProcRelPrev.Height)/2);
      formProcRelPrev.left := floor ((  Screen.Width - formProcRelPrev.Width)/2);
      formProcRelPrev.Show;
    end;}
end;

end.
