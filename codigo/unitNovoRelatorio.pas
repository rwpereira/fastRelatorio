unit unitNovoRelatorio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, cxTextEdit, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Menus, cxButtons, AdvMemo, dxSkinOffice2007Blue, dxSkinOffice2010Blue,
  dxBarBuiltInMenu, cxPC, cxMaskEdit, cxDropDownEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxFDComponents,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TformNovoRelatorio = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    dbeNome: TcxTextEdit;
    Panel2: TPanel;
    btnCriar: TcxButton;
    btnFechar: TcxButton;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    memSql: TAdvMemo;
    Label3: TLabel;
    cboFormato: TcxComboBox;
    Label2: TLabel;
    dbeCategoria: TcxLookupComboBox;
    qryCategoria: TFDQuery;
    dsCategoria: TDataSource;
    procedure btnFecharClick(Sender: TObject);
    procedure btnCriarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FOrientacao: integer;
    FGuidRelCadastro: string;
    FNomeRel: string;
    FRelatorio: integer;
  public
    FListaCampos: TStringList;
  end;

var
  formNovoRelatorio: TformNovoRelatorio;

implementation

{$R *.dfm}

uses unitDM, unitPrincipal, unitClassRel;

procedure TformNovoRelatorio.btnCriarClick(Sender: TObject);
var
  l: TStringList;
  q: TFDQuery;
  x: integer;
  r: TRel;

begin
  if trim(dbeNome.Text)='' then
    begin
      MessageDlg('Favor informar um nome de relatório', mtWarning, [mbOK], 0);
      exit;
    end;

  if trim(cboFormato.Text)='' then
    begin
      MessageDlg('Favor informar um modelo padrão de exportação.', mtWarning, [mbOK], 0);
      exit;
    end;

  if trim(dbeCategoria.Text)='' then
    begin
      MessageDlg('Favor informar uma categoria.', mtWarning, [mbOK], 0);
      exit;
    end;

  self.Hide;



  l := TStringList.Create;

  if (trim(memSql.Lines.Text)<>'') then
     begin
       if dm.SqlEhValido(memSql.Lines.Text) then
         begin
           q := TFDQuery.Create(nil);
           q.Connection := dm.cnn;
           q.SQL.Text := memSql.Lines.Text;
           FListaCampos := TStringList.Create;
           q.GetFieldNames(FListaCampos);
           for x:=0 to FListaCampos.Count-1 do
             begin
               if (x<20) then l.Add(FListaCampos[x]);
             end;
         end;
     end;
  FreeAndNil(q);

  if l.Count > 0 then
    begin
      r := TRel.Create(l, FOrientacao, memSql.Lines, dbeNome.Text );
      r.BuscaTipoCampos;
//      r.CriarVariavel('v_chave');
//      r.IncluirScriptChave;


      q := TFDQuery.Create(nil);
      q.Connection := dm.cnn;

      q.SQL.Text := memSql.Lines.Text;
      q.Prepare;
      for x:=0 to q.ParamCount-1 do
        begin
//          ShowMessage(q.Params[x].DisplayName);
        end;
      FreeAndNil(q);


      if (r.CriarRelPesq(2)) then
        begin
          FGuidRelCadastro := r.Guid;
          FNomeRel  := r.FNomeRel;
          FRelatorio:= r.FRelatorio;

//          Result := True;
        end;
     end;








  formPrincipal.Novo(dbeNome.Text, memSql.Lines.Text, cboFormato.Text, r.frxReport, FGuidRelCadastro, dbeCategoria.EditValue);
  self.Close;
end;

procedure TformNovoRelatorio.btnFecharClick(Sender: TObject);
begin
  close;
end;

procedure TformNovoRelatorio.FormCreate(Sender: TObject);
begin
  qryCategoria.Open;
end;

end.
