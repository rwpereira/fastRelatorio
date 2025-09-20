unit unitExportacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinOffice2007Blue,
  dxSkinOffice2010Blue, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.ComCtrls, cxControls, System.ImageList,
  Vcl.ImgList, cxContainer, cxEdit, cxTreeView, Vcl.StdCtrls, cxButtons,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxTextEdit, FireDAC.Stan.StorageBin;

type
  TformExportacao = class(TForm)
    Panel1: TPanel;
    btnFechar: TcxButton;
    btnAbrir: TcxButton;
    lista: TcxTreeView;
    img: TImageList;
    save: TSaveDialog;
    qryExporta: TFDQuery;
    storage: TFDStanStorageBinLink;
    Label1: TLabel;
    dbeCaminho: TcxTextEdit;
    btnProcurar: TcxButton;
    procedure btnFecharClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure btnAbrirClick(Sender: TObject);
    procedure btnProcurarClick(Sender: TObject);
  private
    stRel: TStringList;
  public
    procedure MontarLista;

  end;

var
  formExportacao: TformExportacao;

implementation

{$R *.dfm}

uses unitDM;

{ TformExportacao }

procedure TformExportacao.btnAbrirClick(Sender: TObject);
var
  guid: string;
  I: Integer;
  no: TTreeNode;
begin
//  guid := stRel[lista.Selected.Index];

  if trim(dbeCaminho.Text)='' then
    begin
      MessageDlg('Favor informar um nome de arquivo.', mtWarning, [mbOK], 0);
      btnProcurar.SetFocus;
      exit;
    end;


  if (lista.SelectionCount = 0) then
    begin
      MessageDlg('Favor selecionar um relatório para exportar.', mtWarning, [mbOK], 0);
      exit;
    end;

    lista.Selected.Count;



  for I := 0 to lista.SelectionCount-1 do
    begin
      no := lista.Selections[i];
//      ShowMessage(no.Text);

      if guid='' then
         guid := QuotedStr(stRel[lista.Selections[i].StateIndex ])
       else
         guid := guid + ', ' + QuotedStr(stRel[lista.Selections[i].StateIndex ]);
    end;


  try
    qryExporta.SQL.Add(' where r.i_fs_relatorio in (' + guid + ')');
    qryExporta.Open;
    qryExporta.SaveToFile(dbeCaminho.Text, sfBinary);
    qryExporta.Close;
    MessageDlg('Exportado com sucesso.', mtInformation, [mbOK] ,0 );


  except on e:exception do
    begin
      MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0);
      exit;
    end;

  end;

end;

procedure TformExportacao.btnFecharClick(Sender: TObject);
begin
  close;
end;

procedure TformExportacao.btnProcurarClick(Sender: TObject);
begin
  if save.Execute then
    begin
      dbeCaminho.Text := save.FileName;
    end;
end;

procedure TformExportacao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TformExportacao.FormCreate(Sender: TObject);
begin
  stRel := TStringList.Create;
  MontarLista;
end;

procedure TformExportacao.MontarLista;
var
  q: TFDQuery;    x: integer;
  no1, no2: TTreeNode;
  categoria: string;
begin
  try
    q:= TFDQuery.Create(nil);
    q.Connection := dm.cnn;
    q.SQL.Text := 'select i_fs_relatorio, nome, tipo_padrao, (select fs_relatorio_categoria from fs_relatorio_categoria ' +
                  '  where fs_relatorio_categoria.i_fs_relatorio_categoria=fs_relatorio.i_fs_relatorio_categoria) categoria' +
                  ' from fs_relatorio order by 4 desc, nome';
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
    if no1 <> nil then no1.Expand(false);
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
