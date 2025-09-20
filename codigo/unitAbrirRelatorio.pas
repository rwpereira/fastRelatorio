unit unitAbrirRelatorio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.ExtCtrls, cxContainer, cxEdit,
  cxTreeView, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.StdCtrls, dxSkinsCore,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinOffice2007Blue, dxSkinOffice2010Blue,
  Vcl.Menus, cxButtons, htmltv, System.ImageList, Vcl.ImgList;

type
  TformAbrirRelatorio = class(TForm)
    Panel1: TPanel;
    btnFechar: TcxButton;
    btnAbrir: TcxButton;
    img: TImageList;
    lista: TcxTreeView;
    procedure FormCreate(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAbrirClick(Sender: TObject);
  private
    stRel: TStringList;
  public
    procedure MontarLista;
  end;

var
  formAbrirRelatorio: TformAbrirRelatorio;

implementation

{$R *.dfm}

uses unitDM, unitEditarRelatorio, unitPrincipal;


procedure TformAbrirRelatorio.btnAbrirClick(Sender: TObject);
var
  guid, nome: string;
begin
  if lista.SelectionCount = 0 then
    begin
      MessageDlg('Selecione um relatório para abrir.', mtWarning, [mbOK], 0);
      exit;
    end;

  self.Hide;
  guid := stRel[lista.Selected.StateIndex];
  nome := lista.Selected.Text;
  formPrincipal.Editar(nome, guid );
  self.Close;
end;

procedure TformAbrirRelatorio.btnFecharClick(Sender: TObject);
begin
  close;
end;

procedure TformAbrirRelatorio.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TformAbrirRelatorio.FormCreate(Sender: TObject);
begin
  stRel := TStringList.Create;
  MontarLista;
end;

procedure TformAbrirRelatorio.MontarLista;
var
  q: TFDQuery;
  no1, no2: TTreeNode;
  categoria: string;
  x: integer;
begin
  try
    q:= TFDQuery.Create(nil);

    q.Connection := dm.cnn;
    q.SQL.Text := 'select i_fs_relatorio, nome, tipo_padrao, (select fs_relatorio_categoria from ' + dm.schema + 'fs_relatorio_categoria ' +
                  '  where ' + dm.schema + 'fs_relatorio_categoria.i_fs_relatorio_categoria=' + dm.schema + 'fs_relatorio.i_fs_relatorio_categoria) categoria' +
                  ' from ' + dm.schema + 'fs_relatorio order by 4 desc, nome';
    q.Open;
    lista.Items.BeginUpdate;

    categoria := '';
    x := 0;
    while not q.Eof do
      begin
        if (categoria <> q.FieldByName('categoria').AsString) then
          begin
            no1 := lista.Items.AddChildFirst(nil, q.FieldByName('categoria').AsString);
            no1.ImageIndex    := 0;
            no1.SelectedIndex := 0;
            categoria := q.FieldByName('categoria').AsString;
          end;


        stRel.Add(q.Fields[0].AsString);
        no2 := lista.Items.AddChild(no1, q.Fields[1].AsString);
        no2.StateIndex := x;

        if (q.Fields[2].AsString = 'PDF') then
          begin
            no2.ImageIndex    := 2;
            no2.SelectedIndex := 2;
          end else
        if (q.Fields[2].AsString = 'Excel') then
          begin
            no2.ImageIndex    := 3;
            no2.SelectedIndex := 3;
          end else
        if (q.Fields[2].AsString = 'CSV') then
          begin
            no2.ImageIndex    := 4;
            no2.SelectedIndex := 4;
          end else
        if (q.Fields[2].AsString = 'TXT') then
          begin
            no2.ImageIndex    := 5;
            no2.SelectedIndex := 5;
          end else
        if (q.Fields[2].AsString = 'HTML') then
          begin
            no2.ImageIndex    := 6;
            no2.SelectedIndex := 6;
          end else
        if (q.Fields[2].AsString = 'Word') then
          begin
            no2.ImageIndex    := 7;
            no2.SelectedIndex := 7;
          end else
        if (q.Fields[2].AsString = 'XML') then
          begin
            no2.ImageIndex    := 8;
            no2.SelectedIndex := 8;
          end else
        if (q.Fields[2].AsString = 'JPG') then
          begin
            no2.ImageIndex    := 9;
            no2.SelectedIndex := 9;
          end else
        if (q.Fields[2].AsString = 'DBF') then
          begin
            no2.ImageIndex    := 10;
            no2.SelectedIndex := 10;
          end else
          begin
            no2.ImageIndex    := 1;
            no2.SelectedIndex := 1;
          end;
        x := x+1;
        q.Next;
      end;
      if (no1<>nil) then no1.Expand(false);
    lista.Items.EndUpdate;
    q.Close;
    FreeAndNil(q);

  except on e:exception do
    begin
      MessageDlg('Erro: ' + e.Message, mtError, [mbOK], 0);
      exit;
    end;

  end;
end;

end.
